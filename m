From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] better-adb-sync: init at 1.4.0
Date: Mon, 12 Jan 2026 05:16:11 +0000
Message-ID: <478934.rc2680897443@nixpkgs.nixlore.dev>
In-Reply-To: <478934.patch.660fab09e5e5@nixpkgs.nixlore.dev>
References: <478934@nixpkgs.nixlore.dev> <478934.patch.660fab09e5e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478934#discussion_r2680897443
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/better-adb-sync/package.nix b/pkgs/by-name/be/better-adb-sync/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "better-adb-sync";
> +  version = "1.4.0";
> +  pyproject = true;
> +
> +  src = fetchPypi {

Fetching directly from upstream would be preferred
