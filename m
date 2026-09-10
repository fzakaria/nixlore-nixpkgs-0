From: "svrana" <svrana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxgw-bright: init at 5.528
Date: Thu, 10 Sep 2026 02:10:22 +0000
Message-ID: <550851.rc3974840644@nixpkgs.nixlore.dev>
In-Reply-To: <550851.patch.454e7859397f@nixpkgs.nixlore.dev>
References: <550851@nixpkgs.nixlore.dev> <550851.patch.454e7859397f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550851#discussion_r3974840644
X-GitHub-Login: svrana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lx/lxgw-bright/package.nix b/pkgs/by-name/lx/lxgw-bright/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/lxgw/LxgwBright";
> +    description = "A merged font of Ysabeau and LXGW WenKai.";
> +    license = lib.licenses.ofl;
> +    platforms = lib.platforms.all;
> +  };

All new packages must have a maintainer.
