From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steel-language-server: use openssl over vendored version
Date: Wed, 07 Oct 2026 03:33:03 +0000
Message-ID: <571148.rc4202788746@nixpkgs.nixlore.dev>
In-Reply-To: <571148.rc4202699867@nixpkgs.nixlore.dev>
References: <571148@nixpkgs.nixlore.dev> <571148.rc4202699867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571148#discussion_r4202788746
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steel-language-server/package.nix b/pkgs/by-name/st/steel-language-server/package.nix
> @@ -14,11 +15,15 @@ rustPlatform.buildRustPackage {
>      postPatch
>      ;
>  
> +  env.OPENSSL_NO_VENDOR = 1;

I know, I just think having it `true` is more readable, also makes it consistent with the main `steel` package
