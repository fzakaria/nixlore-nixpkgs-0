From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ndisc6: update, modernize, adopt
Date: Fri, 19 Jun 2026 23:34:39 +0000
Message-ID: <533125.rc3444929408@nixpkgs.nixlore.dev>
In-Reply-To: <533125.patch.9fc012c17f94@nixpkgs.nixlore.dev>
References: <533125@nixpkgs.nixlore.dev> <533125.patch.9fc012c17f94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533125#discussion_r3444929408
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nd/ndisc6/package.nix b/pkgs/by-name/nd/ndisc6/package.nix
> @@ -3,19 +3,22 @@
> [...]
> -  version = "1.0.4";
> +  version = "1.0.8";
>  
>    src = fetchurl {
> -    url = "https://www.remlab.net/files/ndisc6/archive/ndisc6-${finalAttrs.version}.tar.bz2";
> -    sha256 = "07swyar1hl83zxmd7fqwb2q0c0slvrswkcfp3nz5lknrk15dmcdb";
> +    url = "https://www.remlab.net/files/ndisc6/ndisc6-${finalAttrs.version}.tar.bz2";
> +    sha256 = "sha256-Hy+y3BFydwqloJ05c4pE2LdTzF4uJeMGynhoL5/qC08=";

```suggestion
    hash = "sha256-Hy+y3BFydwqloJ05c4pE2LdTzF4uJeMGynhoL5/qC08=";
```
