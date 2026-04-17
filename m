From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wcag-lsp: init at 0.5.12
Date: Fri, 17 Apr 2026 01:19:31 +0000
Message-ID: <510740.rc3097358249@nixpkgs.nixlore.dev>
In-Reply-To: <510740.patch.6559d1109b9a@nixpkgs.nixlore.dev>
References: <510740@nixpkgs.nixlore.dev> <510740.patch.6559d1109b9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510740#discussion_r3097358249
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wc/wcag-lsp/package.nix b/pkgs/by-name/wc/wcag-lsp/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  pname = "wcag-lsp";
> +  version = "0.5.12";
> +
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "maxischmaxi";
> +    repo = finalAttrs.pname;

```suggestion
    repo = "wcag-lsp";
```
Please duplicate this here instead of referencing.
