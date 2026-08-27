From: "ErmitaVulpe" <ErmitaVulpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surge-downloader: init at 0.12.1
Date: Thu, 27 Aug 2026 10:22:48 +0000
Message-ID: <488785.rc3870834071@nixpkgs.nixlore.dev>
In-Reply-To: <488785.rc3845951822@nixpkgs.nixlore.dev>
References: <488785@nixpkgs.nixlore.dev> <488785.rc3845951822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488785#discussion_r3870834071
X-GitHub-Login: ErmitaVulpe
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

Can be, but I wanted to keep it consistent with other packages of this
https://repology.org/project/surge-downloader/versions
