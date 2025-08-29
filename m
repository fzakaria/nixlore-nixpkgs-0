From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] keepercommander: init at 17.1.3
Date: Fri, 29 Aug 2025 06:47:18 +0000
Message-ID: <438135.rc2309308927@nixpkgs.nixlore.dev>
In-Reply-To: <438135.patch.db20e7d26c2e@nixpkgs.nixlore.dev>
References: <438135@nixpkgs.nixlore.dev> <438135.patch.db20e7d26c2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438135#discussion_r2309308927
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keepercommander/default.nix b/pkgs/development/python-modules/keepercommander/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +  pname = "keepercommander";
> +  version = "17.1.3";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "Keeper-Security";
> +    repo = "Commander";
> +    rev = "21c5eabf05ca8031da97d3ab9b8bcdc8039c558c";

Does the repo have no tags? It's better to specify one here, if present
