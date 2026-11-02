From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.httpx-aiohttp: 0.1.12 -> 0.2.0
Date: Mon, 02 Nov 2026 16:57:00 +0000
Message-ID: <575779.rc4445214034@nixpkgs.nixlore.dev>
In-Reply-To: <575779.patch.cbc5e3f86015@nixpkgs.nixlore.dev>
References: <575779@nixpkgs.nixlore.dev> <575779.patch.cbc5e3f86015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575779#discussion_r4445214034
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/httpx-aiohttp/default.nix b/pkgs/development/python-modules/httpx-aiohttp/default.nix
> @@ -9,14 +9,14 @@
>  
>  buildPythonPackage rec {

If you don't mind, let's switch to `finalAttrs`.
