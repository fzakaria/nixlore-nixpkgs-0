From: "scarlet-storm" <scarlet-storm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ansible_2_{16,17}: fix build
Date: Sat, 06 Sep 2025 03:23:15 +0000
Message-ID: <440320.c3260299275@nixpkgs.nixlore.dev>
In-Reply-To: <440320@nixpkgs.nixlore.dev>
References: <440320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440320#issuecomment-3260299275
X-GitHub-Login: scarlet-storm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you share a short reproducible example? Seems like at least hydra is happy building it?

```
nix build -v -L --no-link --refresh "nixpkgs/master#ansible_2_16"
```
Hydra is failing
https://hydra.nixos.org/job/nixpkgs/trunk/ansible_2_16.x86_64-linux
https://hydra.nixos.org/job/nixpkgs/trunk/ansible_2_17.x86_64-linux
Packages are defined here
https://github.com/NixOS/nixpkgs/blob/8386cdf184ce05fad7ece763cdafc6ff5d565871/pkgs/top-level/all-packages.nix#L6413-L6432
