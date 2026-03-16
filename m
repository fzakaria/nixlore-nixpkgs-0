From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] periodic-table-cli: init at 2.1.2
Date: Mon, 16 Mar 2026 23:01:09 +0000
Message-ID: <478478.rc2943463245@nixpkgs.nixlore.dev>
In-Reply-To: <478478.patch.6b4ec64c1086@nixpkgs.nixlore.dev>
References: <478478@nixpkgs.nixlore.dev> <478478.patch.6b4ec64c1086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478478#discussion_r2943463245
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/periodic-table-cli/package.nix b/pkgs/by-name/pe/periodic-table-cli/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  # package has no external deps
> +  postPatch = ''
> +    cp ${./package-lock.json} package-lock.json
> +    mkdir -p node_modules
> +  '';
> +  forceEmptyCache = true;
> +  dontNpmBuild = true;
> +  npmDepsHash = "sha256-36TjC+80gaU15UvkY9Ssc8sBoThsyclN1z8ux5b53Cc=";

These kind of hashes are usually defined just after `src`, so one might expect to find it there.
