From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sebaubuntu-libs: init at 1.5.0-unstable-2025-07-25
Date: Sat, 30 Aug 2025 14:47:00 +0000
Message-ID: <433029.rc2311970129@nixpkgs.nixlore.dev>
In-Reply-To: <433029.rc2311827117@nixpkgs.nixlore.dev>
References: <433029@nixpkgs.nixlore.dev> <433029.rc2311827117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433029#discussion_r2311970129
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sebaubuntu-libs/default.nix b/pkgs/development/python-modules/sebaubuntu-libs/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  poetry-core,
> +  pyelftools,
> +  requests,
> +}:
> +
> +buildPythonPackage {
> +  pname = "sebaubuntu-libs";
> +  version = "1.5.0-unstable-2025-07-25";

v1.5.0 currently doesn't build because pyelftools from nixpkgs is too new:
```
pyelftools<0.32,>=0.29 not satisfied by version 0.32
```
