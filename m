From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] metis: 5.1.0 -> 5.2.1 + cmake4 patch; gklib: init at 5.1.1-unstable-2025-07-15
Date: Thu, 18 Sep 2025 20:00:26 +0000
Message-ID: <444054.rc2360988050@nixpkgs.nixlore.dev>
In-Reply-To: <444054.patch.7f8cf3a9557f@nixpkgs.nixlore.dev>
References: <444054@nixpkgs.nixlore.dev> <444054.patch.7f8cf3a9557f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444054#discussion_r2360988050
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/metis/package.nix b/pkgs/by-name/me/metis/package.nix
> @@ -1,28 +1,50 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "http://glaros.dtc.umn.edu/gkhome/fetch/sw/metis/metis-${version}.tar.gz";
> -    sha256 = "1cjxgh41r8k6j029yxs8msp3z6lcnpm16g5pvckk35kc7zhfpykn";
> +  src = fetchFromGitHub {
> +    owner = "KarypisLab";
> +    repo = "METIS";
> +    rev = "refs/tags/v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
