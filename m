From: "malikwirin" <malikwirin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] markitdown-mcp: init at 0.1.5b1
Date: Fri, 13 Feb 2026 12:21:58 +0000
Message-ID: <488333.rc2803942261@nixpkgs.nixlore.dev>
In-Reply-To: <488333.rc2779382308@nixpkgs.nixlore.dev>
References: <488333@nixpkgs.nixlore.dev> <488333.rc2779382308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488333#discussion_r2803942261
X-GitHub-Login: malikwirin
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

I think I got it, thank you!
