From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxcrypt: fix cygwin build
Date: Tue, 06 Jan 2026 22:23:22 +0000
Message-ID: <476257.rc2666480488@nixpkgs.nixlore.dev>
In-Reply-To: <476257.rc2658039108@nixpkgs.nixlore.dev>
References: <476257@nixpkgs.nixlore.dev> <476257.rc2658039108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476257#discussion_r2666480488
X-GitHub-Login: corngood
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

I'm not sure if there's any appetite to take this as-is, but I've added the link anyway.
