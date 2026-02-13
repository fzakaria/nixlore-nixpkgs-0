From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ha-mcp: init at 6.6.1
Date: Fri, 13 Feb 2026 17:28:31 +0000
Message-ID: <490166.rc2805305885@nixpkgs.nixlore.dev>
In-Reply-To: <490166.rc2805276078@nixpkgs.nixlore.dev>
References: <490166@nixpkgs.nixlore.dev> <490166.rc2805276078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490166#discussion_r2805305885
X-GitHub-Login: JamieMagee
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

Sorry about that. I'm not a Python dev, and I just took it from their `pyproject.toml`:

https://github.com/homeassistant-ai/ha-mcp/blob/b3ed2c9360ce0d635de59091f00f5fff818314ab/pyproject.toml#L2
