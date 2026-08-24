From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surge-downloader: init at 0.12.1
Date: Mon, 24 Aug 2026 17:37:48 +0000
Message-ID: <488785.rc3845951822@nixpkgs.nixlore.dev>
In-Reply-To: <488785.patch.02353e176cab@nixpkgs.nixlore.dev>
References: <488785@nixpkgs.nixlore.dev> <488785.patch.02353e176cab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488785#discussion_r3845951822
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surge-downloader/package.nix b/pkgs/by-name/su/surge-downloader/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  buildGoModule,
> +  fetchFromGitHub,
> +  lib,
> +  nix-update-script,
> +  writableTmpDirAsHomeHook,
> +}:
> +buildGoModule (finalAttrs: {
> +  pname = "surge-downloader";

Can be `surge-dm` given https://github.com/SurgeDM/Surge.
