From: "iank" <iank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] liquid-dsp: 1.6.0 -> 1.8.0
Date: Mon, 06 Jul 2026 19:30:29 +0000
Message-ID: <538038.rc3531558846@nixpkgs.nixlore.dev>
In-Reply-To: <538038.rc3518120437@nixpkgs.nixlore.dev>
References: <538038@nixpkgs.nixlore.dev> <538038.rc3518120437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538038#discussion_r3531558846
X-GitHub-Login: iank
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

I'll defer to @viraptor since fm-tune is his package. I'm not in a rush to get the liquid-dsp update merged. But if he's busy and okay with this patch going in for now, I'm happy to follow up and remove it later.
