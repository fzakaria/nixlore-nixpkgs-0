From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kibot: init at 1.8.5
Date: Mon, 18 May 2026 21:01:02 +0000
Message-ID: <505852.rc3262114645@nixpkgs.nixlore.dev>
In-Reply-To: <505852.patch.c12d12ef0363@nixpkgs.nixlore.dev>
References: <505852@nixpkgs.nixlore.dev> <505852.patch.c12d12ef0363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505852#discussion_r3262114645
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kicad/package.nix b/pkgs/by-name/ki/kicad/package.nix
> @@ -84,13 +85,15 @@
>  
>  let
>    baseName =
> -    if testing then
> +    if version9 then

Can't we use some sort of version here instead?
