From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mieru: 3.19.1 -> 3.19.2
Date: Wed, 17 Sep 2025 21:10:57 +0000
Message-ID: <441759.rc2356795059@nixpkgs.nixlore.dev>
In-Reply-To: <441759.patch.95a11e5a08d7@nixpkgs.nixlore.dev>
References: <441759@nixpkgs.nixlore.dev> <441759.patch.95a11e5a08d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441759#discussion_r2356795059
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mieru/package.nix b/pkgs/by-name/mi/mieru/package.nix
> @@ -23,6 +24,9 @@ buildGoModule rec {
>      "-w"
>    ];
>  
> +  # `__darwinAllowLocalNetworking` doesn't help
> +  doCkeck = !stdenv.hostPlatform.isDarwin;

Typo.
