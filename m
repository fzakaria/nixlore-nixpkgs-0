From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiogram: 3.21.0 -> 3.22.0
Date: Thu, 11 Sep 2025 18:54:42 +0000
Message-ID: <442033.rc2342065461@nixpkgs.nixlore.dev>
In-Reply-To: <442033.patch.191f6441d8ed@nixpkgs.nixlore.dev>
References: <442033@nixpkgs.nixlore.dev> <442033.patch.191f6441d8ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442033#discussion_r2342065461
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiogram/default.nix b/pkgs/development/python-modules/aiogram/default.nix
> @@ -48,6 +49,7 @@ buildPythonPackage rec {
>      aiofiles
>      aiohttp
>      certifi
> +    cryptography

cryptography is optional dependency.
