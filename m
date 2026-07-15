From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ams: fix use tag version
Date: Wed, 15 Jul 2026 04:43:52 +0000
Message-ID: <541876.rc3584509653@nixpkgs.nixlore.dev>
In-Reply-To: <541876.patch.df1ec056f55d@nixpkgs.nixlore.dev>
References: <541876@nixpkgs.nixlore.dev> <541876.patch.df1ec056f55d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541876#discussion_r3584509653
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/ams/package.nix b/pkgs/by-name/am/ams/package.nix
> @@ -12,14 +12,14 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "ams";
> -  version = "unstable-2019-04-27";
> +  version = "220";
>  
>    src = fetchgit {
>      url = "https://git.code.sf.net/p/alsamodular/ams.git";
>      sha256 = "0qdyz5llpa94f3qx1xi1mz97vl5jyrj1mqff28p5g9i5rxbbk8z9";

```suggestion
    hash = "sha256-6aO5Vs8lplcuEs7hGmT2stB90q8h9tDxcCSpS2n5vmE=";
```
