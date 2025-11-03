From: "adamecooper" <adamecooper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sphinxcontrib-mermaid: init at 1.0.0
Date: Mon, 03 Nov 2025 14:30:50 +0000
Message-ID: <457940.rc2486687854@nixpkgs.nixlore.dev>
In-Reply-To: <457940.rc2485575340@nixpkgs.nixlore.dev>
References: <457940@nixpkgs.nixlore.dev> <457940.rc2485575340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457940#discussion_r2486687854
X-GitHub-Login: adamecooper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-mermaid/default.nix b/pkgs/development/python-modules/sphinxcontrib-mermaid/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  ];
> +
> +  optional-dependencies = {
> +    test = [
> +      defusedxml
> +      myst-parser
> +      pytest
> +      ruff

Removed.
