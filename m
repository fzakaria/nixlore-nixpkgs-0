From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.spectacle: fix OCR runtime loading
Date: Wed, 22 Apr 2026 09:24:43 +0000
Message-ID: <512240.rc3122923441@nixpkgs.nixlore.dev>
In-Reply-To: <512240.rc3122921946@nixpkgs.nixlore.dev>
References: <512240@nixpkgs.nixlore.dev> <512240.rc3122921946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512240#discussion_r3122923441
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/plasma/spectacle/default.nix b/pkgs/kde/plasma/spectacle/default.nix
> @@ -13,7 +14,17 @@ in
>  mkKdeDerivation {
>    pname = "spectacle";
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/KDE/spectacle/commit/13b0be099e7abe9bbb17b90e62c2e83afb248db7.patch";

Another nit: please add a comment describing what the patch does and why it's being backported
