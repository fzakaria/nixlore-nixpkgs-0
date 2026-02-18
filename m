From: "nadir-ishiguro" <nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reef: init at 0.2.0
Date: Wed, 18 Feb 2026 10:26:52 +0000
Message-ID: <491368.rc2821538244@nixpkgs.nixlore.dev>
In-Reply-To: <491368.rc2820269617@nixpkgs.nixlore.dev>
References: <491368@nixpkgs.nixlore.dev> <491368.rc2820269617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491368#discussion_r2821538244
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reef/package.nix b/pkgs/by-name/re/reef/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    repo = "reef";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-FP7cnqYIICb4JCYk9ytvSp4yxW+xW2SUVqhELdTGLZQ=";
> +  };
> +
> +  cargoHash = "sha256-UmazwJqsWXQK3bniDLyNCLXHrgrF3iHRPugOAkRzhv8=";
> +
> +  postInstall = ''

Ha, I actually [did at first](https://github.com/NixOS/nixpkgs/commit/d758cbebf535a78330a3bcf99ad6718f7c2e1daf) but saw most other derivations use this pattern and thought this would be easier to grasp.

Is this the recommended way going forward?
