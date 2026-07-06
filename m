From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] liquid-dsp: 1.6.0 -> 1.8.0
Date: Mon, 06 Jul 2026 12:06:21 +0000
Message-ID: <538038.rc3528689610@nixpkgs.nixlore.dev>
In-Reply-To: <538038.rc3518120437@nixpkgs.nixlore.dev>
References: <538038@nixpkgs.nixlore.dev> <538038.rc3518120437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538038#discussion_r3528689610
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fm/fm-tune/package.nix b/pkgs/by-name/fm/fm-tune/package.nix
> @@ -25,6 +25,10 @@ stdenv.mkDerivation (finalAttrs: {
>      soapysdr
>    ];
>  
> +  postPatch = ''
> +    substituteInPlace Makefile --replace std=c99 std=gnu99

Should we wait for the change first or do you prefer to have this merged first?
