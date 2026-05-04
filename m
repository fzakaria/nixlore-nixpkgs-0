From: "3JlOy-PYCCKUi" <3JlOy-PYCCKUi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireproxy: 1.0.10 -> 1.1.2
Date: Mon, 04 May 2026 14:58:05 +0000
Message-ID: <516379.rc3182454616@nixpkgs.nixlore.dev>
In-Reply-To: <516379.rc3181683677@nixpkgs.nixlore.dev>
References: <516379@nixpkgs.nixlore.dev> <516379.rc3181683677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516379#discussion_r3182454616
X-GitHub-Login: 3JlOy-PYCCKUi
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

forgot about that, done
