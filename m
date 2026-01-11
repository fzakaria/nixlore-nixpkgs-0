From: "ryuryu333" <ryuryu333@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bats: add usage example to longDescription
Date: Sun, 11 Jan 2026 07:22:30 +0000
Message-ID: <478728.rc2679302118@nixpkgs.nixlore.dev>
In-Reply-To: <478728.rc2679182165@nixpkgs.nixlore.dev>
References: <478728@nixpkgs.nixlore.dev> <478728.rc2679182165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478728#discussion_r2679302118
X-GitHub-Login: ryuryu333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bats/package.nix b/pkgs/by-name/ba/bats/package.nix
> @@ -255,6 +255,21 @@ resholve.mkDerivation rec {
> [...]
> +        bats-support
> +
> +      An example of building this package with a few libraries:
> +
> +        bats.withLibraries (p: [
> +          p.bats-assert
> +          p.bats-support
> +        ])

Applied the suggestions. Thanks!
