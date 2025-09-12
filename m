From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdf2htmlex: init at 0.18.8.rc1
Date: Fri, 12 Sep 2025 11:32:58 +0000
Message-ID: <433307.rc2343921373@nixpkgs.nixlore.dev>
In-Reply-To: <433307.patch.bf29a6134dcd@nixpkgs.nixlore.dev>
References: <433307@nixpkgs.nixlore.dev> <433307.patch.bf29a6134dcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433307#discussion_r2343921373
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdf2htmlex/fontforge.nix b/pkgs/by-name/pd/pdf2htmlex/fontforge.nix
> @@ -0,0 +1,107 @@
> [...]
> +  zlib,
> +  fontforge,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "fontforge";
> +  # Follow https://github.com/pdf2htmlEX/pdf2htmlEX/blob/v0.18.8.rc1/buildScripts/versionEnvs
> +  version = "20200314";

This version is also very old
