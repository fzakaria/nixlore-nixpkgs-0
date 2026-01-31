From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn-zpm: init at 6.0.0-rc.13
Date: Sat, 31 Jan 2026 12:30:24 +0000
Message-ID: <485402.rc2749504685@nixpkgs.nixlore.dev>
In-Reply-To: <485402.rc2747568728@nixpkgs.nixlore.dev>
References: <485402@nixpkgs.nixlore.dev> <485402.rc2747568728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485402#discussion_r2749504685
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yarn-zpm/package.nix b/pkgs/by-name/ya/yarn-zpm/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "Yarn is an open-source package manager for JavaScript and TypeScript projects";
> +    homepage = "https://yarn6.netlify.app";
> +    changelog = "https://github.com/yarnpkg/zpm/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.gpl3Plus;
> +    platforms = with lib.platforms; linux ++ darwin;

I am basing this off of the platform support of whatever is currently released: https://github.com/yarnpkg/zpm/releases/tag/v6.0.0-rc.13

Also their GitHub Actions are configured for those platforms: https://github.com/yarnpkg/zpm/blob/356dd70be5deb59b95362fcf8c4b2ca71b4aaf1d/.github/workflows/build.yml#L23-L30
