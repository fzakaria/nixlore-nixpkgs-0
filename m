From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Reapply "nixos/nixpkgs.config: make use of the module defined in config
Date: Fri, 07 Aug 2026 10:21:34 +0000
Message-ID: <523622.c5215795324@nixpkgs.nixlore.dev>
In-Reply-To: <523622@nixpkgs.nixlore.dev>
References: <523622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523622#issuecomment-5215795324
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also did some local testing by building `nix-build pkgs/top-level/release.nix -A unstable --arg supportedSystems '["x86_64-linux"]'`, but yeah will merge it now, it does not feel like any more reviews will come in anytime soon.
