From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hare-lsp: init at 0.2.1
Date: Sat, 03 Oct 2026 16:52:18 +0000
Message-ID: <567177.rc4174008126@nixpkgs.nixlore.dev>
In-Reply-To: <567177.patch.7d7d39e6c717@nixpkgs.nixlore.dev>
References: <567177@nixpkgs.nixlore.dev> <567177.patch.7d7d39e6c717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567177#discussion_r4174008126
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hare-lsp/package.nix b/pkgs/by-name/ha/hare-lsp/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +
> +  src = fetchFromSourcehut {
> +    owner = "~whynothugo";
> +    repo = "hare-lsp";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
