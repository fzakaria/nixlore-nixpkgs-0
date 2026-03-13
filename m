From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging-next] apache-orc: 2.2.1 -> 2.3.0, fix build with protobuf 34
Date: Fri, 13 Mar 2026 15:34:54 +0000
Message-ID: <499475.rc2932021145@nixpkgs.nixlore.dev>
In-Reply-To: <499475.patch.fc00bcd2f582@nixpkgs.nixlore.dev>
References: <499475@nixpkgs.nixlore.dev> <499475.patch.fc00bcd2f582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499475#discussion_r2932021145
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apache-orc/package.nix b/pkgs/by-name/ap/apache-orc/package.nix
> @@ -69,7 +83,7 @@ stdenv.mkDerivation (finalAttrs: {
>      ORC_FORMAT_URL = orc-format;
>      PROTOBUF_HOME = protobuf;
>      SNAPPY_ROOT = snappy.dev;
> -    ZLIB_ROOT = zlib.dev;
> +    ZLIB_HOME = zlib.dev;
>      ZSTD_ROOT = zstd.dev;

```suggestion
    ZSTD_HOME = zstd.dev;
```
seems to be preferred too
