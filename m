From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] codex-acp: 0.9.2 -> 0.12.0
Date: Tue, 28 Apr 2026 23:07:53 +0000
Message-ID: <510691.rc3157741445@nixpkgs.nixlore.dev>
In-Reply-To: <510691.patch.5c8d88ee00c5@nixpkgs.nixlore.dev>
References: <510691@nixpkgs.nixlore.dev> <510691.patch.5c8d88ee00c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510691#discussion_r3157741445
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codex-acp/librusty_v8.nix b/pkgs/by-name/co/codex-acp/librusty_v8.nix
> @@ -0,0 +1,23 @@
> [...]
> +  hash =
> +    {
> +      x86_64-linux = "sha256-5ktNmeSuKTouhGJEqJuAF4uhA4LBP7WRwfppaPUpEVM=";
> +      aarch64-linux = "sha256-2/FlsHyBvbBUvARrQ9I+afz3vMGkwbW0d2mDpxBi7Ng=";
> +      x86_64-darwin = "sha256-YwzSQPG77NsHFBfcGDh6uBz2fFScHFFaC0/Pnrpke7c=";
> +      aarch64-darwin = "sha256-v+LJvjKlbChUbw+WWCXuaPv2BkBfMQzE4XtEilaM+Yo=";
> +    }
> +    .${stdenv.hostPlatform.system};

This is missing an or throw to not generate a syntax error on other platforms.
