From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workerd: init at 1.20261022.1
Date: Mon, 23 Nov 2026 19:10:25 +0000
Message-ID: <578422.rc4670658019@nixpkgs.nixlore.dev>
In-Reply-To: <578422.rc4647745020@nixpkgs.nixlore.dev>
References: <578422@nixpkgs.nixlore.dev> <578422.rc4647745020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578422#discussion_r4670658019
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/workerd/package.nix b/pkgs/by-name/wo/workerd/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +      aarch64-linux = "sha256-33xS2VSvHCwzZNF2tTSyfnS+YVb9PUcDTYmAfCc09ws=";
> +      aarch64-darwin = "sha256-rSx0pN8jB4jIM66InWKRH0y4LMhsmHuUpStR7Ch2bX0=";
> +    };
> +  };
> +
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +

I added the comment further up in the file
