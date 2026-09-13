From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustfs: 1.0.0-rc.5 -> 1.0.0-rc.6
Date: Sun, 13 Sep 2026 15:09:17 +0000
Message-ID: <562911.rc3999965789@nixpkgs.nixlore.dev>
In-Reply-To: <562911.patch.37d97728968a@nixpkgs.nixlore.dev>
References: <562911@nixpkgs.nixlore.dev> <562911.patch.37d97728968a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562911#discussion_r3999965789
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustfs/package.nix b/pkgs/by-name/ru/rustfs/package.nix
> @@ -110,8 +110,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
>        name = "rustfs-update-script";
>        runtimeInputs = [ nix-update ];
>        text = ''
> -        nix-update rustfs
> -        nix-update rustfs.console
> +        nix-update rustfs --version=unstable

I originally skipped having these in here with the assumption that we were almost at stable. But with rc.6 now, I'll assume we may have more. When they finally release stable we can pull these out.
