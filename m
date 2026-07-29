From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asmc-linux: 2.36.25 -> 2.39.07
Date: Wed, 29 Jul 2026 13:38:49 +0000
Message-ID: <546180.rc3674779413@nixpkgs.nixlore.dev>
In-Reply-To: <546180.patch.d80cceda10dd@nixpkgs.nixlore.dev>
References: <546180@nixpkgs.nixlore.dev> <546180.patch.d80cceda10dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546180#discussion_r3674779413
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asmc-linux/package.nix b/pkgs/by-name/as/asmc-linux/package.nix
> @@ -2,15 +2,16 @@
> [...]
> -  version = "2.36.25";
> +  version = "2.39.07";
>    src = fetchFromGitHub {
>      owner = "nidud";
>      repo = "asmc_linux";
> -    rev = "4ee70bde4439bdd9c772d08527dba6d50f2e5a88";
> -    hash = "sha256-/yJC1OQGRgy9T/U2VB0MohSsD1ImLnHYM/8Y8fIWhVE=";
> +    rev = "v${finalAttrs.version}";

For tags:

```suggestion
    tag = "v${finalAttrs.version}";
```
