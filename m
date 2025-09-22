From: "jasonodoom" <jasonodoom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lcagent: init at 0.1.0
Date: Mon, 22 Sep 2025 16:00:29 +0000
Message-ID: <445102.rc2369169550@nixpkgs.nixlore.dev>
In-Reply-To: <445102.rc2366667864@nixpkgs.nixlore.dev>
References: <445102@nixpkgs.nixlore.dev> <445102.rc2366667864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445102#discussion_r2369169550
X-GitHub-Login: jasonodoom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lc/lcagent/package.nix b/pkgs/by-name/lc/lcagent/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    repo = "lcagent";
> +    rev = finalAttrs.version;
> +    hash = "sha256-Kr3VQ56V+Neo4CrKX5AasuftXNNJCx4NnsPz1UBBCog=";
> +  };
> +
> +  buildInputs = [
> +    bison
> +    flex

@acid-bong thanks, please see: https://github.com/NixOS/nixpkgs/pull/445102/commits/aaf932647d3c8ee76df7af83eef26609d345750f
