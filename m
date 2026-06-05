From: "nick-linux8" <nick-linux8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] browsertrix-crawler: init at 1.12.4
Date: Fri, 05 Jun 2026 21:10:35 +0000
Message-ID: <441904.rc3365410330@nixpkgs.nixlore.dev>
In-Reply-To: <441904.patch.d6fa94697cca@nixpkgs.nixlore.dev>
References: <441904@nixpkgs.nixlore.dev> <441904.patch.d6fa94697cca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441904#discussion_r3365410330
X-GitHub-Login: nick-linux8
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

There is no `checkPhase` defined and no check hook in `nativeBuildInputs` was this intentional to leave here?
