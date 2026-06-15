From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] compsize: adopt and give it some care
Date: Mon, 15 Jun 2026 18:32:44 +0000
Message-ID: <527207.rc3415705776@nixpkgs.nixlore.dev>
In-Reply-To: <527207.patch.67936cc4f741@nixpkgs.nixlore.dev>
References: <527207@nixpkgs.nixlore.dev> <527207.patch.67936cc4f741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527207#discussion_r3415705776
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/compsize/package.nix b/pkgs/by-name/co/compsize/package.nix
> @@ -2,49 +2,45 @@
> [...]
> -  });
> -
> -in
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation {
>    pname = "compsize";
> -  version = "1.5";
> +  version = "unstable-2023-12-24";

Versions must start with a number. Unstable versions should start with the base-version (e.g. `1.5-unstable-2026-12-24` if 1.5 was the most recent tag in `d79eacf7`'s history). When there has never been a release, we use `0-unstable-YYYY-MM-DD`.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning
