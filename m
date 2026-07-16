From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdns: enable darwin builds
Date: Thu, 16 Jul 2026 23:02:56 +0000
Message-ID: <542674.rc3599411512@nixpkgs.nixlore.dev>
In-Reply-To: <542674.patch.99d6de7edc7d@nixpkgs.nixlore.dev>
References: <542674@nixpkgs.nixlore.dev> <542674.patch.99d6de7edc7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542674#discussion_r3599411512
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdns/package.nix b/pkgs/by-name/pd/pdns/package.nix
> @@ -105,7 +109,7 @@ stdenv.mkDerivation (finalAttrs: {
>      description = "Authoritative DNS server";
>      homepage = "https://www.powerdns.com";
>      platforms = lib.platforms.unix;
> -    broken = stdenv.hostPlatform.isDarwin;
> +    broken = false;

```suggestion
```
