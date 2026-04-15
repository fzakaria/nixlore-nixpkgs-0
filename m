From: "remix7531" <remix7531@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lean-lsp-mcp: init at 0.26.1; python3Packages.leanclient: init at 0.9.4
Date: Wed, 15 Apr 2026 15:16:10 +0000
Message-ID: <510225.rc3087508529@nixpkgs.nixlore.dev>
In-Reply-To: <510225.rc3086445508@nixpkgs.nixlore.dev>
References: <510225@nixpkgs.nixlore.dev> <510225.rc3086445508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510225#discussion_r3087508529
X-GitHub-Login: remix7531
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/leanclient/default.nix b/pkgs/development/python-modules/leanclient/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  pname = "leanclient";
> +  version = "0.9.4";
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit (finalAttrs) pname version;
> +    hash = "sha256-AaFOGSWcrbofbAKnBAihGJtNk9bwZo88cFFFLpmNBLU=";
> +  };

Ohh. I though its one PR per package, sorry. I rebased this one. Should I close the other two?
