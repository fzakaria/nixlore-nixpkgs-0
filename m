From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] markitdown-mcp: init at 0.1.5b1
Date: Sun, 08 Feb 2026 15:12:56 +0000
Message-ID: <488333.rc2779382308@nixpkgs.nixlore.dev>
In-Reply-To: <488333.patch.e2cbf7353bd1@nixpkgs.nixlore.dev>
References: <488333@nixpkgs.nixlore.dev> <488333.patch.e2cbf7353bd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488333#discussion_r2779382308
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/markitdown-mcp/package.nix b/pkgs/by-name/ma/markitdown-mcp/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  sourceRoot = "${src.name}/packages/markitdown-mcp";
> +
> +  build-system = [
> +    python3.pkgs.hatchling
> +  ];
> +
> +  nativeBuildInputs = [
> +    python3.pkgs.pythonRelaxDepsHook

You can just use pythonRelaxDeps like you did below without the need to put it here.
