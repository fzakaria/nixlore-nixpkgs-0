From: "somasis" <somasis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] radiotray-ng: 0.2.9 -> 0.2.10.1; adopt as maintainer
Date: Sat, 10 Jan 2026 01:12:28 +0000
Message-ID: <476505.rc2678070755@nixpkgs.nixlore.dev>
In-Reply-To: <476505.rc2675693073@nixpkgs.nixlore.dev>
References: <476505@nixpkgs.nixlore.dev> <476505.rc2675693073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476505#discussion_r2678070755
X-GitHub-Login: somasis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radiotray-ng/package.nix b/pkgs/by-name/ra/radiotray-ng/package.nix
> @@ -50,13 +50,13 @@ let
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "ebruck";
>      repo = "radiotray-ng";
> -    tag = "v${finalAttrs.version}";
> -    hash = "sha256-rRD/IfVnOxowr2mO2BB2hcHK5ByZSmTbcgYdULogYUs=";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-GYSacYKS0az5sqPqZhnuTZOT9NSzW+P9o5r5p0RhTtI=";

No, no reason, I think it's just because I used `nurl` and it must have preferred using `rev` in writing the `fetchFromGitHub` block. Fixed.
