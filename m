From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: mark failing packages as broken
Date: Sun, 02 Nov 2025 00:57:35 +0000
Message-ID: <451447.rc2484034432@nixpkgs.nixlore.dev>
In-Reply-To: <451447.rc2483854176@nixpkgs.nixlore.dev>
References: <451447@nixpkgs.nixlore.dev> <451447.rc2483854176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451447#discussion_r2484034432
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/datadog_trace/default.nix b/pkgs/development/php-packages/datadog_trace/default.nix
> @@ -55,6 +57,5 @@ buildPecl rec {
>        bsd3
>      ];
>      teams = [ lib.teams.php ];
> -    broken = lib.versionAtLeast php.version "8.4";

No, and I didn't implement the "combine all builds for a package across all versions" logic for PHP. Removed.
