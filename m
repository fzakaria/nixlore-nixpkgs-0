From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vue-language-server: 3.2.9 -> 3.3.6
Date: Fri, 03 Jul 2026 18:43:06 +0000
Message-ID: <537169.rc3521454229@nixpkgs.nixlore.dev>
In-Reply-To: <537169.patch.990f3a5ccaf4@nixpkgs.nixlore.dev>
References: <537169@nixpkgs.nixlore.dev> <537169.patch.990f3a5ccaf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537169#discussion_r3521454229
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vu/vue-language-server/package.nix b/pkgs/by-name/vu/vue-language-server/package.nix
> @@ -4,30 +4,41 @@
> [...]
>      owner = "vuejs";
>      repo = "language-tools";
>      rev = "v${finalAttrs.version}";
> -    hash = "sha256-q/5erEPVtXdpsyGnxuq+QySsZKibvKLvniDI1glIP0s=";
> +    hash = "sha256-uiYhVVRiHyq+0S8czBY082vsqtCPqj29K9DjH0f+8u4=";
>    };
>  
> +  patches = [ ./add-pkg-pr-new-integrities.patch ];

Looks like upstream fixed the issues in https://github.com/vuejs/language-tools/commit/26ceb0c3aee2177a8a70efd6de042dbfcd5dfc7f, the commit immediately after release v3.3.6. Doesn't look like there has been a new release yet so we can continue with the patch until the next release maybe?
