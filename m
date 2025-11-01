From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: mark failing packages as broken
Date: Sat, 01 Nov 2025 19:07:02 +0000
Message-ID: <451447.rc2483854176@nixpkgs.nixlore.dev>
In-Reply-To: <451447@nixpkgs.nixlore.dev>
References: <451447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451447#discussion_r2483854176
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/datadog_trace/default.nix b/pkgs/development/php-packages/datadog_trace/default.nix
> @@ -55,6 +57,5 @@ buildPecl rec {
>        bsd3
>      ];
>      teams = [ lib.teams.php ];
> -    broken = lib.versionAtLeast php.version "8.4";

Did you check if this applies to all PHP versions?
