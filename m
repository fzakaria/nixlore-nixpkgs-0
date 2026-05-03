From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-pkgs-forge: init at 0.4.0
Date: Sun, 03 May 2026 22:49:16 +0000
Message-ID: <516028.rc3178891236@nixpkgs.nixlore.dev>
In-Reply-To: <516028.patch.caaeb6519c94@nixpkgs.nixlore.dev>
References: <516028@nixpkgs.nixlore.dev> <516028.patch.caaeb6519c94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516028#discussion_r3178891236
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-pkgs-forge/package.nix b/pkgs/by-name/gi/git-pkgs-forge/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    hash = "sha256-z3T/FzY+9D1156kRuiTzPX1S6ZidYnuqUWFdP5pNtMg=";
> +  };
> +  vendorHash = "sha256-iJ3igNOEbuMaW++yoNVHX29RlGneuFySZ/dm1F9+jec=";
> +
> +  meta = {
> +    description = "Go library and CLI for working with git forges";
> +    mainProgram = "forge";
> +    homepage = "https://github.com/git-pkgs/forge";

```suggestion
    homepage = "https://github.com/git-pkgs/forge";
    changelog = "https://github.com/git-pkgs/forge/releases/tag/${finalAttrs.src.tag}"
```
