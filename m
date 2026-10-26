From: "joaosreis" <joaosreis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.clickhouse-sqlalchemy: fix update script and package version
Date: Mon, 26 Oct 2026 14:28:19 +0000
Message-ID: <579175.rc4378406882@nixpkgs.nixlore.dev>
In-Reply-To: <579175.rc4376836607@nixpkgs.nixlore.dev>
References: <579175@nixpkgs.nixlore.dev> <579175.rc4376836607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579175#discussion_r4378406882
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clickhouse-sqlalchemy/default.nix b/pkgs/development/python-modules/clickhouse-sqlalchemy/default.nix
> @@ -7,13 +7,13 @@
> [...]
> +  unstableGitUpdater,
>    nixosTests,
>  }:
>  
>  buildPythonPackage (finalAttrs: {
>    pname = "clickhouse-sqlalchemy";
> -  version = "0.3.2-unstable-2025-11-24";
> +  version = "0.3.2-unstable-2025-11-25";

Yes, GitHub shows you the commit date according to your timezone, hence why I originally set it to 2025-11-24, as I based it on what GitHub showed me. However, `unstableGitUpdater` uses the exact date used in the commit, which is 2025-11-25 00:48:42 +0300.
