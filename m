From: "kpbaks" <kpbaks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimdoc-language-server: init at 0.1.2
Date: Sun, 22 Mar 2026 18:23:46 +0000
Message-ID: <502264.rc2971879028@nixpkgs.nixlore.dev>
In-Reply-To: <502264.patch.ef68c92298e7@nixpkgs.nixlore.dev>
References: <502264@nixpkgs.nixlore.dev> <502264.patch.ef68c92298e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502264#discussion_r2971879028
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vimdoc-language-server/package.nix b/pkgs/by-name/vi/vimdoc-language-server/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +    hash = "sha256-gN1xbpMhQgVLNeLJRpWt1XCCGmwc0NIwhwaotx1K37U=";
> +  };
> +
> +  cargoHash = "sha256-oiqmRXfSjZLRGDnPf8o/Or1CnTltvSx9o3GKcNcUi4M=";
> +
> +  meta = {
> +    description = "Language server for vim help files";
> +    homepage = "https://github.com/barrettruth/vimdoc-language-server";

Add link to changelog

```suggestion
    description = "Language server for vim help files";
    homepage = "https://github.com/barrettruth/vimdoc-language-server";
    changelog = "https://github.com/barrettruth/vimdoc-language-server/releases/tag/v${finalAttrs.version}";
```
