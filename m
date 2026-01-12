From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libpqxx: enable tests, enable structuredAttrs
Date: Mon, 12 Jan 2026 13:21:01 +0000
Message-ID: <476936.rc2682252307@nixpkgs.nixlore.dev>
In-Reply-To: <476936.patch.e22ded9d9fb3@nixpkgs.nixlore.dev>
References: <476936@nixpkgs.nixlore.dev> <476936.patch.e22ded9d9fb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476936#discussion_r2682252307
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libpqxx/package.nix b/pkgs/by-name/li/libpqxx/package.nix
> @@ -23,22 +29,48 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    nativeBuildInputs = [
> +    # Needed because Makefile.am is patched to disable the tools/lint test.

Actually, updating those is not a bad idea, but they "often" break things hence it cannot be done per default everywhere.
