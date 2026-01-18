From: "TheColorman" <TheColorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] argononed: unstable-2022-03-25 -> 0.4.1-unstable-2025-12-26
Date: Sun, 18 Jan 2026 13:48:21 +0000
Message-ID: <481187.rc2702427414@nixpkgs.nixlore.dev>
In-Reply-To: <481187.rc2702420343@nixpkgs.nixlore.dev>
References: <481187@nixpkgs.nixlore.dev> <481187.rc2702420343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481187#discussion_r2702427414
X-GitHub-Login: TheColorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/argononed/package.nix b/pkgs/by-name/ar/argononed/package.nix
> @@ -5,16 +5,15 @@
>    dtc,
>    installShellFiles,
>  }:
> -
>  stdenv.mkDerivation {
>    pname = "argononed";
> -  version = "unstable-2022-03-26";
> +  version = "unstable-2025-12-26";

The last release before this commit was 0.4.1, so I've called it `0.4.1-unstable-2025-12-26`, I'm assuming the guidelines don't mean that it should have been `0.4-unstable-2025-12-26`.
