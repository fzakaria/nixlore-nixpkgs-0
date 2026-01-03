From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxcrypt: fix cygwin build
Date: Sat, 03 Jan 2026 21:22:02 +0000
Message-ID: <476257.rc2659157317@nixpkgs.nixlore.dev>
In-Reply-To: <476257.rc2658039108@nixpkgs.nixlore.dev>
References: <476257@nixpkgs.nixlore.dev> <476257.rc2658039108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476257#discussion_r2659157317
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxcrypt/default.nix b/pkgs/development/libraries/libxcrypt/default.nix
> @@ -19,6 +19,10 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-cVE6McAaQovM1TZ6Mv2V8RXW2sUPtbYMd51ceUKuwHE=";
>    };
>  
> +  patches = [
> +    ./fix-symver-on-non-elf.patch
> +  ];

We should put that link in the code
```suggestion
  patches = [
    # https://github.com/besser82/libxcrypt/pull/221
    ./fix-symver-on-non-elf.patch
  ];
```
