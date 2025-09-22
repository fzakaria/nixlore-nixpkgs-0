From: "pilz0" <pilz0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aks-mcp-server: init at v0.0.08
Date: Mon, 22 Sep 2025 17:17:43 +0000
Message-ID: <443662.rc2369506734@nixpkgs.nixlore.dev>
In-Reply-To: <443662.patch.7d75b5a7cda6@nixpkgs.nixlore.dev>
References: <443662@nixpkgs.nixlore.dev> <443662.patch.7d75b5a7cda6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443662#discussion_r2369506734
X-GitHub-Login: pilz0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ak/aks-mcp-server/package.nix b/pkgs/by-name/ak/aks-mcp-server/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  azure-cli,
> +  kubectl,
> +  stdenv,
> +}:
> +
> +buildGoModule (finalAttrs: {
> +  pname = "aks-mcp-server";
> +  version = "v0.0.8";

```suggestion
  version = "0.0.8";
```
