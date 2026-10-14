From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lean-lsp-mcp: 0.28.1 -> 0.31.0
Date: Wed, 14 Oct 2026 21:12:49 +0000
Message-ID: <568834.rc4276321941@nixpkgs.nixlore.dev>
In-Reply-To: <568834.patch.29bc96b1dbcb@nixpkgs.nixlore.dev>
References: <568834@nixpkgs.nixlore.dev> <568834.patch.29bc96b1dbcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568834#discussion_r4276321941
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lean-lsp-mcp/package.nix b/pkgs/by-name/le/lean-lsp-mcp/package.nix
> @@ -15,21 +22,22 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
>  
> -  build-system = with python3Packages; [ setuptools ];
> +  build-system = with pythonPackages; [ setuptools ];
>  
> -  dependencies = with python3Packages; [
> +  dependencies = with pythonPackages; [
>      leanclient
>      mcp

```suggestion
    mcp_2
```
