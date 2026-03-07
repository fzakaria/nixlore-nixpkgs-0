From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] argonaut: init at 2.14.1
Date: Sat, 07 Mar 2026 21:53:21 +0000
Message-ID: <474068.rc2900646406@nixpkgs.nixlore.dev>
In-Reply-To: <474068.patch.bfdb4e398ce6@nixpkgs.nixlore.dev>
References: <474068@nixpkgs.nixlore.dev> <474068.patch.bfdb4e398ce6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474068#discussion_r2900646406
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/argonaut/package.nix b/pkgs/by-name/ar/argonaut/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  pname = "argonaut";
> +  version = "2.14.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "darksworm";
> +    repo = "argonaut";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-2cxbKVATwmSSPbK3H6TTrvh2XmBJ2rtlrEtlPFUwkZw=";

```suggestion
    hash = "sha256-vD7XDgENQWexNNMq41W0eC0snUA+JUZeXIBTCH1lbks=";
```
