From: "drawbu" <drawbu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sprite: 0.0.1-rc48 -> 2026-10-20-hotfix.1
Date: Thu, 29 Oct 2026 18:53:27 +0000
Message-ID: <576253.rc4416588114@nixpkgs.nixlore.dev>
In-Reply-To: <576253.rc4402641928@nixpkgs.nixlore.dev>
References: <576253@nixpkgs.nixlore.dev> <576253.rc4402641928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576253#discussion_r4416588114
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/sprite/package.nix b/pkgs/by-name/sp/sprite/package.nix
> @@ -9,28 +9,28 @@
> [...]
> +  dontUnpack = true;
>  
>    nativeBuildInputs = [ makeWrapper ] ++ lib.optional stdenv.hostPlatform.isLinux autoPatchelfHook;
>  
>    installPhase = ''
>      mkdir -p $out/bin
> -    install -m 755 sprite $out/bin/
> +    install -m 755 $src $out/bin/sprite

Oh! Yeah mb that's right
