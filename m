From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-mcp-server: init at 0.0.60
Date: Sun, 15 Nov 2026 11:22:10 +0000
Message-ID: <512939.rc4578152717@nixpkgs.nixlore.dev>
In-Reply-To: <512939.patch.1161c24a5e17@nixpkgs.nixlore.dev>
References: <512939@nixpkgs.nixlore.dev> <512939.patch.1161c24a5e17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512939#discussion_r4578152717
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubernetes-mcp-server/package.nix b/pkgs/by-name/ku/kubernetes-mcp-server/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +}:
> +
> +buildGoModule (finalAttrs: {
> +  pname = "kubernetes-mcp-server";
> +  version = "0.0.60";

```suggestion
  version = "0.1.3";
```
