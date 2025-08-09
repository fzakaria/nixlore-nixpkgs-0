From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix_2_3: drop and raise minver to 2.18
Date: Sat, 09 Aug 2025 22:10:40 +0000
Message-ID: <428076.rc2265012449@nixpkgs.nixlore.dev>
In-Reply-To: <428076.patch.fa0cba1c398f@nixpkgs.nixlore.dev>
References: <428076@nixpkgs.nixlore.dev> <428076.patch.fa0cba1c398f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428076#discussion_r2265012449
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/release.nix b/lib/tests/release.nix
> @@ -2,21 +2,14 @@
> [...]
>    pkgsBB ? pkgs.pkgsBuildBuild,
>    nix ? pkgs-nixVersions.stable,
>    nixVersions ? [
> -    pkgs-nixVersions.minimum
> +    pkgs-nixVersions.nix_2_24
>      nix
>      pkgs-nixVersions.latest
>    ],

And/or a TODO comment here for testing the minver?
