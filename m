From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdcc-cli: Init with 0.1.0
Date: Wed, 23 Jul 2025 14:15:36 +0000
Message-ID: <427039.rc2225754158@nixpkgs.nixlore.dev>
In-Reply-To: <427039.r3047661618@nixpkgs.nixlore.dev>
References: <427039@nixpkgs.nixlore.dev> <427039.r3047661618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427039#discussion_r2225754158
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xd/xdcc-cli/package.nix b/pkgs/by-name/xd/xdcc-cli/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-rPMerxQLB+/S3FtM4e5lCk0yAOUtWRhA8debwxbqmNI=";
> +  };
> +
> +  cargoHash = "sha256-qAQkKGyLEUR4Pf5KVjqBsdyFxsgD/docRWKrQsf7KVo=";
> +
> +  meta = {
> +    description = "A CLI tool for downloading files using XDCC written in Rust";

```suggestion
    description = "CLI tool for downloading files using XDCC written in Rust";
```
