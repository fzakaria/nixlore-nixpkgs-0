From: "shamil2" <shamil2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode, opencode-desktop: 1.19.0 -> 2.0.32
Date: Sat, 17 Oct 2026 11:08:10 +0000
Message-ID: <569770.rc4302450789@nixpkgs.nixlore.dev>
In-Reply-To: <569770.rc4299651082@nixpkgs.nixlore.dev>
References: <569770@nixpkgs.nixlore.dev> <569770.rc4299651082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569770#discussion_r4302450789
X-GitHub-Login: shamil2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -104,116 +104,82 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    darwin.autoSignDarwinBinariesHook
>    ];
>  
> +  env.MODELS_DEV_API_JSON = "${models-dev}/dist/_api.json";
> +  env.OPENCODE_DISABLE_MODELS_FETCH = true;
> +  env.OPENCODE_VERSION = finalAttrs.version;
> +  env.OPENCODE_CHANNEL = "prod";
> +  env.NODE_OPTIONS = "--max-old-space-size=4096";

Done, restored `env = { ... };` syntax.
