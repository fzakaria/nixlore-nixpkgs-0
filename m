From: "bryanhonof" <bryanhonof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newlisp: change upstream to Debian
Date: Tue, 28 Apr 2026 06:18:36 +0000
Message-ID: <514276.rc3151964012@nixpkgs.nixlore.dev>
In-Reply-To: <514276.patch.6958643cd7fd@nixpkgs.nixlore.dev>
References: <514276@nixpkgs.nixlore.dev> <514276.patch.6958643cd7fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514276#discussion_r3151964012
X-GitHub-Login: bryanhonof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/newlisp/package.nix b/pkgs/by-name/ne/newlisp/package.nix
> @@ -39,9 +41,10 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      '';
> -    homepage = "https://www.newlisp.org/";
> -    downloadPage = "https://www.newlisp.org/downloads/";
> -    changelog = "https://www.newlisp.org/downloads/newlisp-${finalAttrs.version}/doc/CHANGES";
> +    # homepage = "https://www.newlisp.org/";
> +    # downloadPage = "https://www.newlisp.org/downloads/";
> +    downloadPage = "https://packages.debian.org/trixie/source/newlisp";
> +    # changelog = "https://www.newlisp.org/downloads/newlisp-${finalAttrs.version}/doc/CHANGES";

```suggestion
    downloadPage = "https://packages.debian.org/trixie/source/newlisp";
```
