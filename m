From: "ArcticNimbat" <ArcticNimbat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odamex: 0.9.5 -> 11.0.0
Date: Thu, 21 Aug 2025 02:01:34 +0000
Message-ID: <432760.rc2289682861@nixpkgs.nixlore.dev>
In-Reply-To: <432760.rc2288499382@nixpkgs.nixlore.dev>
References: <432760@nixpkgs.nixlore.dev> <432760.rc2288499382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432760#discussion_r2289682861
X-GitHub-Login: ArcticNimbat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/od/odamex/package.nix b/pkgs/by-name/od/odamex/package.nix
> @@ -1,54 +1,82 @@
> [...]
> +    alsa-lib
>    ];
>  
>    installPhase = ''
>      runHook preInstall
> -  ''
> -  + (
> -    if stdenv.hostPlatform.isDarwin then

I have, on a previous PR for this package I was told that was OK; however it wouldn't build nowadays with that, and I do not have a Mac to troubleshoot on.
