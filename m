From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xyce: 7.9 -> 7.10
Date: Sun, 07 Dec 2025 07:22:46 +0000
Message-ID: <468110.rc2596131348@nixpkgs.nixlore.dev>
In-Reply-To: <468110.rc2595200034@nixpkgs.nixlore.dev>
References: <468110@nixpkgs.nixlore.dev> <468110.rc2595200034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468110#discussion_r2596131348
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xy/xyce/package.nix b/pkgs/by-name/xy/xyce/package.nix
> @@ -171,6 +162,7 @@ stdenv.mkDerivation rec {
>    ];
>  
>    postInstall = lib.optionalString enableDocs ''
> +    pushd /build/${xyce_src.name}

I'll push with the change.
