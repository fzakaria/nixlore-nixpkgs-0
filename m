From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boringssl: unstable-2024-09-20 -> 0.20250818.0
Date: Thu, 25 Sep 2025 07:01:52 +0000
Message-ID: <445812.rc2377961440@nixpkgs.nixlore.dev>
In-Reply-To: <445812.rc2377942114@nixpkgs.nixlore.dev>
References: <445812@nixpkgs.nixlore.dev> <445812.rc2377942114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445812#discussion_r2377961440
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/boringssl/package.nix b/pkgs/by-name/bo/boringssl/package.nix
> @@ -59,13 +59,10 @@ buildGoModule {
>  
>      mkdir -p $bin/bin $dev $out/lib
>  
> -    mv tool/bssl $bin/bin
> +    install -Dm755 bssl -t $bin/bin
> +    install -Dm644 libssl.a libcrypto.a libdecrepit.a -t $out/lib

Hi,

It seemed good to me.

Best Regards
