From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libappimage: add dev output
Date: Mon, 28 Sep 2026 12:15:21 +0000
Message-ID: <524183.rc4122011150@nixpkgs.nixlore.dev>
In-Reply-To: <524183.rc3467353899@nixpkgs.nixlore.dev>
References: <524183@nixpkgs.nixlore.dev> <524183.rc3467353899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524183#discussion_r4122011150
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libappimage/package.nix b/pkgs/by-name/li/libappimage/package.nix
> @@ -69,6 +78,11 @@ stdenv.mkDerivation (finalAttrs: {
>      "-DUSE_SYSTEM_XZ=1"
>    ];
>  
> +  postFixup = ''
> +    substituteInPlace $dev/lib/cmake/libappimage/libappimageTargets.cmake \
> +      --replace-fail "$out" "$dev"
> +  '';

Actually not 🤔
