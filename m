From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lean-lsp-mcp: init at 0.26.1; python3Packages.leanclient: init at 0.9.4
Date: Wed, 15 Apr 2026 15:19:00 +0000
Message-ID: <510225.rc3087526011@nixpkgs.nixlore.dev>
In-Reply-To: <510225.rc3086445508@nixpkgs.nixlore.dev>
References: <510225@nixpkgs.nixlore.dev> <510225.rc3086445508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510225#discussion_r3087526011
X-GitHub-Login: MiniHarinn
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

It’s actually fine if dependencies are introduced/updated together in the same PR. Just make sure to separate the commits.

> Should I close the other two?

Yes, please.
