From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tests.fetchtorrent: verify and delete in postFetch
Date: Wed, 12 Nov 2025 11:04:28 +0000
Message-ID: <458193.rc2517875876@nixpkgs.nixlore.dev>
In-Reply-To: <458193.rc2517840124@nixpkgs.nixlore.dev>
References: <458193@nixpkgs.nixlore.dev> <458193.rc2517840124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458193#discussion_r2517875876
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchtorrent/tests.nix b/pkgs/build-support/fetchtorrent/tests.nix
> @@ -2,90 +2,130 @@
> [...]
> +
> +  # Fixed output derivation hash is identical for all derivations: the empty
> +  # directory.
> +  fetchtorrentWithHash =
> +    args:
> +    fetchtorrent (
> +      {
> +        hash = builtins.convertHash {

Added in 2.19.
