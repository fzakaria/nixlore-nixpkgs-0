From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.grip: migrate to pyproject
Date: Mon, 20 Jul 2026 19:51:20 +0000
Message-ID: <543835.rc3617122321@nixpkgs.nixlore.dev>
In-Reply-To: <543835.patch.624bfc3588eb@nixpkgs.nixlore.dev>
References: <543835@nixpkgs.nixlore.dev> <543835.patch.624bfc3588eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543835#discussion_r3617122321
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/grip/default.nix b/pkgs/development/python-modules/grip/default.nix
> @@ -56,11 +61,13 @@ buildPythonPackage rec {
>      py.test -xm "not assumption"
>    '';

We should migrate of `checkPhase` invoking pytest manually
