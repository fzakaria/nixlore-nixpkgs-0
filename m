From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: Add `useDefaultCache` option to control using cache.nixos.org
Date: Tue, 01 Sep 2026 12:23:23 +0000
Message-ID: <558529.c5493884702@nixpkgs.nixlore.dev>
In-Reply-To: <558529@nixpkgs.nixlore.dev>
References: <558529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558529#issuecomment-5493884702
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is tricky to do currently because it is a hardcoded list option, so it requires an override. No diff to existing configurations:

No, not really. This can be done by just using mkForce `nix.settings.substituters = lib.mkForce []`
