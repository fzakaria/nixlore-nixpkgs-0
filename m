From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn-zpm: init at 6.0.0-rc.13
Date: Fri, 30 Jan 2026 18:58:32 +0000
Message-ID: <485402.rc2747568728@nixpkgs.nixlore.dev>
In-Reply-To: <485402.patch.4fed08a424dc@nixpkgs.nixlore.dev>
References: <485402@nixpkgs.nixlore.dev> <485402.patch.4fed08a424dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485402#discussion_r2747568728
X-GitHub-Login: aduh95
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

Is this limitation documented somewhere upstream?
