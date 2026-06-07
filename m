From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpu-viewer: 3.32 -> 3.34
Date: Sun, 07 Jun 2026 22:09:47 +0000
Message-ID: <528902.rc3370165945@nixpkgs.nixlore.dev>
In-Reply-To: <528902.rc3370098744@nixpkgs.nixlore.dev>
References: <528902@nixpkgs.nixlore.dev> <528902.rc3370098744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528902#discussion_r3370165945
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpu-viewer/package.nix b/pkgs/by-name/gp/gpu-viewer/package.nix
> @@ -29,14 +29,15 @@
> [...]
> +  __structuredAttrs = true;
>  
>    src = fetchFromGitHub {
>      owner = "arunsivaramanneo";
>      repo = "gpu-viewer";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-gtYdWNceeB4gKS7s14rM/yt0xeaFA+DVrHR/DDkJouU=";
> +    hash = "sha256-ovgP5RaFAT01zccQiyy1vERBj9OW77v0hMZ0SjoS74M=";

I can only replicate the mismatch on darwin, for which this package is not available anyway. I'd suggest to avoid going in the case-sensitive investigation in this case.
