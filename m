From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Reapply "nixos/nixpkgs.config: make use of the module defined in config
Date: Fri, 07 Aug 2026 10:10:50 +0000
Message-ID: <523622.c5215698012@nixpkgs.nixlore.dev>
In-Reply-To: <523622@nixpkgs.nixlore.dev>
References: <523622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523622#issuecomment-5215698012
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jopejoe1 I think we should give this another try; It was open long enough for people to review.

In addition to the CI checks, I have tested locally:

- `nix-build pkgs/top-level/release.nix -A tarball --arg supportedSystems '["x86_64-linux"]'`
- `nix-build nixos/release.nix -A iso_minimal.x86_64-linux --arg supportedSystems '["x86_64-linux"]'`
