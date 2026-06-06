From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] browsertrix-crawler: init at 1.12.4
Date: Sat, 06 Jun 2026 05:42:28 +0000
Message-ID: <441904.rc3366750636@nixpkgs.nixlore.dev>
In-Reply-To: <441904.rc3365410330@nixpkgs.nixlore.dev>
References: <441904@nixpkgs.nixlore.dev> <441904.rc3365410330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441904#discussion_r3366750636
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/browsertrix-crawler/package.nix b/pkgs/by-name/br/browsertrix-crawler/package.nix
> @@ -0,0 +1,155 @@
> [...]
> +  yarnOfflineCache = fetchYarnDeps {
> +    yarnLock = "${finalAttrs.src}/yarn.lock";
> +    hash = "sha256-jqXSCbFf8SGUE11Ed8JhPbGUGDUgjFyMfbH1goLq1XY=";
> +  };
> +
> +  __structuredAttrs = true;
> +
> +  doCheck = true;

My intention was for the versionCheckHook to fire, but I don't think I need to explicitly set `doCheck` to true either way.
