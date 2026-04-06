From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kermit: fix build
Date: Mon, 06 Apr 2026 02:51:23 +0000
Message-ID: <504607.rc3037749065@nixpkgs.nixlore.dev>
In-Reply-To: <504607.rc3006586991@nixpkgs.nixlore.dev>
References: <504607@nixpkgs.nixlore.dev> <504607.rc3006586991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504607#discussion_r3037749065
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/kermit/package.nix b/pkgs/by-name/ke/kermit/package.nix
> @@ -1,51 +1,63 @@
> [...]
>    ];
>  
>    unpackPhase = ''
> -    mkdir -p src
> -    pushd src
> +    runHook preUnpack
>      tar xvzf $src
> +    runHook postUnpack

       > unpacking source archive /nix/store/8b8vkw55bpqz3xckc47b7h9mypnk1bl5-cku302.tar.gz
       > unpacker appears to have produced no directories
