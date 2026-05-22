From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] veloren: fixed to support darwin
Date: Fri, 22 May 2026 13:45:39 +0000
Message-ID: <521756.rc3288817813@nixpkgs.nixlore.dev>
In-Reply-To: <521756.rc3286028551@nixpkgs.nixlore.dev>
References: <521756@nixpkgs.nixlore.dev> <521756.rc3286028551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521756#discussion_r3288817813
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/veloren/package.nix b/pkgs/by-name/ve/veloren/package.nix
> @@ -45,29 +51,38 @@ rustPlatform.buildRustPackage {
> [...]
> +    desktopToDarwinBundle
>    ];
> 
>    buildInputs = [
> +    shaderc
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isLinux [
>      alsa-lib

I see, thank you!
