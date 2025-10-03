From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fallout-ce, fallout2-ce: move to by-name and modernize, add maintainer
Date: Fri, 03 Oct 2025 18:09:55 +0000
Message-ID: <448244.rc2402880304@nixpkgs.nixlore.dev>
In-Reply-To: <448244.patch.352edc67de2d@nixpkgs.nixlore.dev>
References: <448244@nixpkgs.nixlore.dev> <448244.patch.352edc67de2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448244#discussion_r2402880304
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fallout-ce/package.nix b/pkgs/by-name/fa/fallout-ce/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "fallout-ce";
> +  version = "1.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "alexbatalov";
> +    repo = "fallout1-ce";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
