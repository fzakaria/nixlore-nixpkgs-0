From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix_2_3: drop and raise minver to 2.18
Date: Sun, 10 Aug 2025 10:41:33 +0000
Message-ID: <428076.rc2265223962@nixpkgs.nixlore.dev>
In-Reply-To: <428076.rc2265012449@nixpkgs.nixlore.dev>
References: <428076@nixpkgs.nixlore.dev> <428076.rc2265012449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428076#discussion_r2265223962
X-GitHub-Login: wolfgangwalther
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

See https://github.com/NixOS/nixpkgs/pull/428076#discussion_r2265223879
