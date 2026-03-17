From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gotenberg: 8.25.1 -> 8.27.0; Migrate to finalAttrs
Date: Tue, 17 Mar 2026 16:38:05 +0000
Message-ID: <496891.rc2948108114@nixpkgs.nixlore.dev>
In-Reply-To: <496891.patch.df6f5f1b8e20@nixpkgs.nixlore.dev>
References: <496891@nixpkgs.nixlore.dev> <496891.patch.df6f5f1b8e20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496891#discussion_r2948108114
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gotenberg/package.nix b/pkgs/by-name/go/gotenberg/package.nix
> @@ -100,7 +100,9 @@ buildGo125Module rec {
>        --set PDFCPU_BIN_PATH "${getExe pdfcpu}" \
>        --set PDFTK_BIN_PATH "${getExe pdftk}" \
>        --set QPDF_BIN_PATH "${getExe qpdf}" \
> -      --set UNOCONVERTER_BIN_PATH "${getExe unoconv}"
> +      --set UNOCONVERTER_BIN_PATH "${getExe unoconv}" \
> +      --set CHROMIUM_BIN_PATH "${getExe chromium}" \
> +      --set LIBREOFFICE_BIN_PATH "${libreoffice'}"

Now the package options in the module for this are being ignored.
