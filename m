From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libbluray: 1.3.4 -> 1.4.0
Date: Thu, 06 Nov 2025 19:57:46 +0000
Message-ID: <455710.rc2500620383@nixpkgs.nixlore.dev>
In-Reply-To: <455710.patch.a0b8c3e88ab5@nixpkgs.nixlore.dev>
References: <455710@nixpkgs.nixlore.dev> <455710.patch.a0b8c3e88ab5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455710#discussion_r2500620383
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libbluray/package.nix b/pkgs/by-name/li/libbluray/package.nix
> @@ -66,4 +69,18 @@ stdenv.mkDerivation rec {
> [...]
> +        withBDplus = true;
> +        withJava = true;
> +      };
> +    };
> +    tests = {
> +      # Verify the "full" package when verifying changes to this package
> +      full = passthru.variants.full;
> +    };

```suggestion
    tests = {
      # Verify the "full" package when verifying changes to this package
      full = libbluray-full;
    };
```
