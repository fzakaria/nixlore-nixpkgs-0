From: "aMOPel" <aMOPel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] fetchDenoDeps: init
Date: Wed, 24 Dec 2025 12:17:51 +0000
Message-ID: <453904.rc2645575393@nixpkgs.nixlore.dev>
In-Reply-To: <453904.rc2644553144@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev> <453904.rc2644553144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904#discussion_r2645575393
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/deno/fetch-deno-deps/default.nix b/pkgs/build-support/deno/fetch-deno-deps/default.nix
> @@ -0,0 +1,266 @@
> [...]
> +        nativeBuildInputs = (args.nativeBuildInputs or [ ]) ++ [
> +          fetch-deno-deps-scripts
> +        ];
> +        SSL_CERT_FILE = args.SSL_CERT_FILE or "${cacert}/etc/ssl/certs/ca-bundle.crt";
> +
> +        outputHashMode = "recursive";
> +        outputHash = hash;
> +        outputHashAlgo = "";

https://github.com/NixOS/nixpkgs/pull/453904#discussion_r2609116407

See comment where this was specifically requested
