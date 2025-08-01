From: "linuxmobile" <linuxmobile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] crush: init at 0.1.10
Date: Fri, 01 Aug 2025 04:54:40 +0000
Message-ID: <429934.rc2246901743@nixpkgs.nixlore.dev>
In-Reply-To: <429934.patch.35a804c42f2b@nixpkgs.nixlore.dev>
References: <429934@nixpkgs.nixlore.dev> <429934.patch.35a804c42f2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429934#discussion_r2246901743
X-GitHub-Login: linuxmobile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crush/package.nix b/pkgs/by-name/cr/crush/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  # doCheck = false;
> +  checkFlags = [ "-skip=TestMain" ];
> +
> +  meta = {
> +    description = "The glamourous AI coding agent for your favourite terminal";
> +    homepage = "https://github.com/charmbracelet/crush";
> +    changelog = "https://github.com/charmbracelet/crush/releases/tag/v${version}";

Why are you suggesting this change? It is not a requirement in the contributing guide, and you have not added any context.
