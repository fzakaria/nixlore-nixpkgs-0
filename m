From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] khal: 0.13.0 -> 0.14.0
Date: Tue, 24 Mar 2026 22:05:48 +0000
Message-ID: <503114.rc2984537120@nixpkgs.nixlore.dev>
In-Reply-To: <503114.patch.7d0d42afb8dd@nixpkgs.nixlore.dev>
References: <503114@nixpkgs.nixlore.dev> <503114.patch.7d0d42afb8dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503114#discussion_r2984537120
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kh/khal/package.nix b/pkgs/by-name/kh/khal/package.nix
> @@ -11,25 +11,16 @@
> [...]
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-pbBdScyYQMdT2NjCk2dKPkR75Zcizzco2IkXpHkgPR8=";
> +    hash = "sha256-ltb2c9p/kD0PtYnLxRIm/SNlg+W+Vca6JSA7BahZ9uQ=";
>    };
>  
> -  patches = [
> -    # https://github.com/pimutils/khal/pull/1418/
> -    (fetchpatch {

Remove `fetchpatch` from inputs.
