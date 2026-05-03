From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-pkgs-forge: init at 0.4.0
Date: Sun, 03 May 2026 03:21:07 +0000
Message-ID: <516023.rc3177561172@nixpkgs.nixlore.dev>
In-Reply-To: <516023@nixpkgs.nixlore.dev>
References: <516023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516023#discussion_r3177561172
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-pkgs-forge/package.nix b/pkgs/by-name/gi/git-pkgs-forge/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = "forge";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-z3T/FzY+9D1156kRuiTzPX1S6ZidYnuqUWFdP5pNtMg=";
> +  };
> +  vendorHash = "sha256-iJ3igNOEbuMaW++yoNVHX29RlGneuFySZ/dm1F9+jec=";
> +
> +  meta = {
> +    description = "Go library and CLI for working with git forges.";

```suggestion
    description = "Go library and CLI for working with git forges";
```
