From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperscan: add cmakeFlags for CMake >= 3.5
Date: Thu, 23 Oct 2025 20:00:18 +0000
Message-ID: <450025.c3438899093@nixpkgs.nixlore.dev>
In-Reply-To: <450025@nixpkgs.nixlore.dev>
References: <450025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450025#issuecomment-3438899093
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we need to patch something here too, perhaps? This one builds fine for you? It is failing with the cmake error above for me
```
nix-build -A python313Packages.hyperscan
```
https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/python-modules/hyperscan/default.nix#L57

@Sigmanificient my matrix is @ieda:matrix.org :smile:
