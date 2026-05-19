From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: remove fuse2
Date: Tue, 19 May 2026 14:45:32 +0000
Message-ID: <521729.rc3267216212@nixpkgs.nixlore.dev>
In-Reply-To: <521729.rc3265714300@nixpkgs.nixlore.dev>
References: <521729@nixpkgs.nixlore.dev> <521729.rc3265714300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521729#discussion_r3267216212
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rc/rclone/package.nix b/pkgs/by-name/rc/rclone/package.nix
> @@ -41,10 +40,10 @@ buildGoModule (finalAttrs: {
>    ];
>  
>    buildInputs = lib.optional enableCmount (
> -    if stdenv.hostPlatform.isDarwin then macfuse-stubs else fuse
> +    if stdenv.hostPlatform.isDarwin then macfuse-stubs else fuse3

Yea, this gets set in all-packages. no need to specify explicitly
