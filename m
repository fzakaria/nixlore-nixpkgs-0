From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ha-mcp: init at 6.6.1
Date: Fri, 13 Feb 2026 17:31:45 +0000
Message-ID: <490166.rc2805318743@nixpkgs.nixlore.dev>
In-Reply-To: <490166.rc2805276078@nixpkgs.nixlore.dev>
References: <490166@nixpkgs.nixlore.dev> <490166.rc2805276078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490166#discussion_r2805318743
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/ha-mcp/package.nix b/pkgs/by-name/ha/ha-mcp/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    repo = "ha-mcp";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-yAJbvfIH5ewRTip8whbOKxE479qAihESaiLFTnhpRkY=";
> +  };
> +
> +  build-system = with python3Packages; [
> +    setuptools
> +    wheel

Yeah, projects keep copying from each other rather than the docs. This is one of the most annoying cases.
