From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sphinxcontrib-mermaid: init at 1.0.0
Date: Mon, 03 Nov 2025 07:47:27 +0000
Message-ID: <457940.rc2485575340@nixpkgs.nixlore.dev>
In-Reply-To: <457940.patch.9a17cbd907f6@nixpkgs.nixlore.dev>
References: <457940@nixpkgs.nixlore.dev> <457940.patch.9a17cbd907f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457940#discussion_r2485575340
X-GitHub-Login: sikmir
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

Actually ruff is not needed for tests.
