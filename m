From: "bodby" <bodby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] factor-lang: 0.101 -> 0.102; Switch to pcre2; mark old versions for removal
Date: Tue, 20 Oct 2026 14:49:47 +0000
Message-ID: <573955.c6293700303@nixpkgs.nixlore.dev>
In-Reply-To: <573955@nixpkgs.nixlore.dev>
References: <573955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573955#issuecomment-6293700303
X-GitHub-Login: bodby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I should note that if you are building factor from source there is a lot of customizations you can do with a ~/.factor-boot-rc file to do overrides into the boot image. Yes, that should probably follow XDG spec! lol. 

Different from writing things in `core/` and overriding `factor-unwrapped`?

XDG compliance would be nice. If you could also override where `rc` files are then maybe you could pass their paths to `factor-unwrapped` when overriding and customize it within Nix.
