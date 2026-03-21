From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add XWiki web app
Date: Sat, 21 Mar 2026 18:36:00 +0000
Message-ID: <491912.rc2969951489@nixpkgs.nixlore.dev>
In-Reply-To: <491912.patch.3d9fc9ab0f24@nixpkgs.nixlore.dev>
References: <491912@nixpkgs.nixlore.dev> <491912.patch.3d9fc9ab0f24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491912#discussion_r2969951489
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xw/xwiki-flavor-xip/package.nix b/pkgs/by-name/xw/xwiki-flavor-xip/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  };
> +
> +  dontUnpack = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p "$out"
> +    cp ${finalAttrs.src} "$out"/xwiki-platform-distribution-flavor-xip-${finalAttrs.version}.xip

We want to take the file from the working directory or $source or similar not from src directly
