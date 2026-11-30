From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrow-cpp, pyarrow: 24.0.0 -> 26.0.1
Date: Mon, 30 Nov 2026 20:08:26 +0000
Message-ID: <592017.rc4744823470@nixpkgs.nixlore.dev>
In-Reply-To: <592017.patch.fcdd6f64be95@nixpkgs.nixlore.dev>
References: <592017@nixpkgs.nixlore.dev> <592017.patch.fcdd6f64be95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592017#discussion_r4744823470
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arrow-cpp/package.nix b/pkgs/by-name/ar/arrow-cpp/package.nix
> @@ -201,8 +192,10 @@ stdenv.mkDerivation (finalAttrs: {
>      protobuf # substrait requires protobuf
>      rapidjson
>      re2
> +    simdjson # arrow 26 requires it when ARROW_PARQUET or ARROW_JSON is on
>      snappy
>      thrift
> +    uriparser # required by core Arrow in 26+ (arrow::util::Uri)

```suggestion
    simdjson
    snappy
    thrift
    uriparser
```
