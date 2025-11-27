From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] helix: build tree-sitter grammars from source
Date: Thu, 27 Nov 2025 12:36:27 +0000
Message-ID: <452275.rc2568467177@nixpkgs.nixlore.dev>
In-Reply-To: <452275.patch.9b5c482303b7@nixpkgs.nixlore.dev>
References: <452275@nixpkgs.nixlore.dev> <452275.patch.9b5c482303b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452275#discussion_r2568467177
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helix/package.nix b/pkgs/by-name/he/helix/package.nix
> @@ -1,78 +1,100 @@
> [...]
> -  pname = "helix";
> -  version = "25.07.1";
> -  outputs = [
> -    "out"
> -    "doc"
> -  ];
> +rustPlatform.buildRustPackage (
> +  final:

```suggestion
  finalAttrs:
```
that is the canonical name we usually use
