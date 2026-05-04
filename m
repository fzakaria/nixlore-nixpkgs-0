From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireproxy: 1.0.10 -> 1.1.2
Date: Mon, 04 May 2026 12:57:42 +0000
Message-ID: <516379.rc3181683677@nixpkgs.nixlore.dev>
In-Reply-To: <516379.patch.3265a0c454f5@nixpkgs.nixlore.dev>
References: <516379@nixpkgs.nixlore.dev> <516379.patch.3265a0c454f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516379#discussion_r3181683677
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wireproxy/package.nix b/pkgs/by-name/wi/wireproxy/package.nix
> @@ -23,7 +23,7 @@ buildGoModule (finalAttrs: {
>      "-X main.version=v${finalAttrs.version}"
>    ];
>  
> -  vendorHash = "sha256-uCU5WLCKl5T4I1OccVl7WU0GM/t4RyAEmzHkJ22py30=";
> +  vendorHash = "sha256-T6RN7f05bNVL7gfhaAR0+lKZWqXvMcgjiyPldCmmvU4=";
>  
>    passthru.tests.version = testers.testVersion {
>      package = wireproxy;

Please update the meta.homepage
