From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {s2n-tls,aws-c-cal}: build against aws-lc
Date: Wed, 09 Dec 2026 19:44:03 +0000
Message-ID: <599961.rc4862558886@nixpkgs.nixlore.dev>
In-Reply-To: <599961.patch.f10815ecf8e9@nixpkgs.nixlore.dev>
References: <599961@nixpkgs.nixlore.dev> <599961.patch.f10815ecf8e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599961#discussion_r4862558886
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209194403.aGv_jo8JHZZsqYIs9DWeovN_VCqrO8C73mrQX4Im1KI@z>

> diff --git a/pkgs/by-name/aw/aws-c-cal/package.nix b/pkgs/by-name/aw/aws-c-cal/package.nix
> @@ -24,15 +24,23 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    buildInputs = [
>      aws-c-common
> -    openssl
> +    aws-lc

You can also remove this from buildInputs as propagatedbuildinputs gets concat later in stdenv
```suggestion
```
