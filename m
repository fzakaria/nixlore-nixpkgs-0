From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lean-lsp-mcp: 0.28.1 -> 0.31.0
Date: Fri, 16 Oct 2026 20:51:49 +0000
Message-ID: <568834.rc4299224176@nixpkgs.nixlore.dev>
In-Reply-To: <568834.patch.29bc96b1dbcb@nixpkgs.nixlore.dev>
References: <568834@nixpkgs.nixlore.dev> <568834.patch.29bc96b1dbcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568834#discussion_r4299224176
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lean-lsp-mcp/package.nix b/pkgs/by-name/le/lean-lsp-mcp/package.nix
> @@ -15,21 +15,22 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
>    };
>  
>    build-system = with python3Packages; [ setuptools ];
>  
>    dependencies = with python3Packages; [
>      leanclient
> -    mcp
> +    mcp_2

This is not allowed.
