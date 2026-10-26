From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pysim: update; python3Packages.{pyosmocom,smpp-twisted3}: init
Date: Mon, 26 Oct 2026 04:05:24 +0000
Message-ID: <445219.rc4373838394@nixpkgs.nixlore.dev>
In-Reply-To: <445219.patch.82e228f89c1e@nixpkgs.nixlore.dev>
References: <445219@nixpkgs.nixlore.dev> <445219.patch.82e228f89c1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445219#discussion_r4373838394
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysim/default.nix b/pkgs/development/python-modules/pysim/default.nix
> @@ -2,67 +2,82 @@
> [...]
> +
> +  meta = {
>      description = "Python tool to program SIMs / USIMs / ISIMs";
>      homepage = "https://github.com/osmocom/pysim";
> -    license = licenses.gpl2;
> -    maintainers = with maintainers; [ flokli ];
> +    license = lib.licenses.gpl2;
> +    maintainers = with lib.maintainers; [ flokli ];

I got dropped from here in the meantime. Please find a new maintainer.
