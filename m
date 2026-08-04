From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dispatcharr: init at 0.28.2
Date: Tue, 04 Aug 2026 22:54:11 +0000
Message-ID: <548530.rc3716735254@nixpkgs.nixlore.dev>
In-Reply-To: <548530.patch.9e7704c023fe@nixpkgs.nixlore.dev>
References: <548530@nixpkgs.nixlore.dev> <548530.patch.9e7704c023fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548530#discussion_r3716735254
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dispatcharr/package.nix b/pkgs/by-name/di/dispatcharr/package.nix
> @@ -0,0 +1,206 @@
> [...]
> +    hash = "sha256-rO3ZltWG29/fxFNiWzZP18yAMSUewm43mThQireTbtI=";
> +  };
> +
> +  npmRoot = "frontend";
> +
> +  # mpegts.js depends on webworkify-webpack through a GitHub shorthand
> +  # (`github:xqq/webworkify-webpack`). fetchNpmDeps cannot resolve GitHub
> +  # shorthands, so replace the lockfile entry with the equivalent GitHub tarball

```suggestion
  # (`github:xqq/webworkify-webpack`). fetchNpmDeps cannot correctly handle git deps
  # without a lockfile, so replace the lockfile entry with the equivalent GitHub tarball
```

nit
