From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] config-lsp: init at 0.3.4
Date: Sun, 27 Jul 2025 07:20:19 +0000
Message-ID: <428713.rc2233815377@nixpkgs.nixlore.dev>
In-Reply-To: <428713.patch.aee3fb3085fc@nixpkgs.nixlore.dev>
References: <428713@nixpkgs.nixlore.dev> <428713.patch.aee3fb3085fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428713#discussion_r2233815377
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/config-lsp/package.nix b/pkgs/by-name/co/config-lsp/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    fetchFromGitea {
> +      domain = "git.myzel394.app";
> +      owner = "Myzel394";
> +      repo = "config-lsp";
> +      tag = "v${version}";
> +      hash = "sha256-CwE/nOPZjG2QNo9+1NCI+tkVC5wdpZS05a8vy5LfXkY=";
> +    }
> +    + "/server";

```suggestion
    };
    
    sourceRoot = "${finalAttrs.src.name}/server";
```
