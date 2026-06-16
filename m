From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polonium: reinit at 1.1
Date: Tue, 16 Jun 2026 20:40:45 +0000
Message-ID: <532117.rc3423900422@nixpkgs.nixlore.dev>
In-Reply-To: <532117.rc3423892988@nixpkgs.nixlore.dev>
References: <532117@nixpkgs.nixlore.dev> <532117.rc3423892988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532117#discussion_r3423900422
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polonium/package.nix b/pkgs/by-name/po/polonium/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-Rn6mfn1R7K36fcLfIlt89SSfDQ8r6Ck0lHcI0H/yGWI=";
> +    fetchSubmodules = true;
> +  };
> +
> +  npmDepsHash = "sha256-9j5UxPRfFnaqDAW877TDNHH4rmN5QvzsUSeRVCjIz3g=";
> +
> +  __structuredAttrs = true;

its automatically set in buildNpmPackage. not necessary here
