From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add clang64 toolchain to pkgsCross
Date: Sun, 12 Oct 2025 10:41:40 +0000
Message-ID: <450796.c3394146764@nixpkgs.nixlore.dev>
In-Reply-To: <450796@nixpkgs.nixlore.dev>
References: <450796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450796#issuecomment-3394146764
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You'd do that by adding it to `release-cross.nix`, which is the only entry point that gets built for cross jobs, as a separate jobset.
