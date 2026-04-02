From: "crispyfires" <crispyfires@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surge-downloader: init at 0.7.5
Date: Thu, 02 Apr 2026 20:11:27 +0000
Message-ID: <505892.rc3030111902@nixpkgs.nixlore.dev>
In-Reply-To: <505892.rc3027299866@nixpkgs.nixlore.dev>
References: <505892@nixpkgs.nixlore.dev> <505892.rc3027299866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505892#discussion_r3030111902
X-GitHub-Login: crispyfires
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surge-downloader/package.nix b/pkgs/by-name/su/surge-downloader/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  buildGoModule,
> +  fetchFromGitHub,
> +  stdenv,
> +  nix-update-script,
> +}:
> +
> +buildGoModule (finalAttrs: {
> +  pname = "surge";

Done.
