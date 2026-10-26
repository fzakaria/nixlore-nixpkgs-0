From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shen-scheme: init at 0.50
Date: Mon, 26 Oct 2026 03:08:54 +0000
Message-ID: <570324.rc4373639566@nixpkgs.nixlore.dev>
In-Reply-To: <570324.rc4371769444@nixpkgs.nixlore.dev>
References: <570324@nixpkgs.nixlore.dev> <570324.rc4371769444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570324#discussion_r4373639566
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shen-scheme/package.nix b/pkgs/by-name/sh/shen-scheme/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +  src = fetchurl {
> +    url = "https://github.com/tizoc/shen-scheme/releases/download/v${finalAttrs.version}/shen-scheme-v${finalAttrs.version}-src.tar.gz";
> +    hash = "sha256-KVnulbS9g+AqiPEiDMSFf2bFWHpZKKvJ9+DRcTZHGYY=";
> +  };
> +
> +  strictDeps = true;
> +  enableParallelBuilding = true;
> +  dontStrip = true; # necessary to prevent runtime errors with chez

Yeah that's fine.
