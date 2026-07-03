From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] liquid-dsp: 1.6.0 -> 1.8.0
Date: Fri, 03 Jul 2026 07:14:50 +0000
Message-ID: <538038.rc3518120437@nixpkgs.nixlore.dev>
In-Reply-To: <538038@nixpkgs.nixlore.dev>
References: <538038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538038#discussion_r3518120437
X-GitHub-Login: viraptor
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

I'll fix it upstream so we don't have to carry the patch.
