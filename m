From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ladybird: fix websocket support
Date: Fri, 31 Oct 2025 08:57:27 +0000
Message-ID: <457100.rc2480592264@nixpkgs.nixlore.dev>
In-Reply-To: <457100.patch.b5c94b39c458@nixpkgs.nixlore.dev>
References: <457100@nixpkgs.nixlore.dev> <457100.patch.b5c94b39c458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457100#discussion_r2480592264
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/ladybird/package.nix b/pkgs/by-name/la/ladybird/package.nix
> @@ -80,7 +80,7 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    buildInputs = [
> -    curl
> +    curlFull

```suggestion
    curlFull # Websocket support
```

so we know why it's there and to not change it back
