From: "kacper-uminski" <kacper-uminski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] funkwhale: init at 2.0.18; nixos/funkwhale: init module
Date: Thu, 23 Jul 2026 07:59:05 +0000
Message-ID: <512046.rc3636482948@nixpkgs.nixlore.dev>
In-Reply-To: <512046.patch.a9029e9ba5fc@nixpkgs.nixlore.dev>
References: <512046@nixpkgs.nixlore.dev> <512046.patch.a9029e9ba5fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512046#discussion_r3636482948
X-GitHub-Login: kacper-uminski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fu/funkwhale/frontend.nix b/pkgs/by-name/fu/funkwhale/frontend.nix
> @@ -0,0 +1,73 @@
> [...]
> +  inherit (funkwhale) version src;
> +  sourceRoot = "${finalAttrs.src.name}/front";
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  patches = [
> +    # yarn 4.14 update breaks this https://github.com/NixOS/nixpkgs/pull/513745

#513745 is merged now.
