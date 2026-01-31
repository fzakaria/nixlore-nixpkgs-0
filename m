From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add TuringDB package
Date: Sat, 31 Jan 2026 22:28:33 +0000
Message-ID: <485413.rc2750124357@nixpkgs.nixlore.dev>
In-Reply-To: <485413.r3733779259@nixpkgs.nixlore.dev>
References: <485413@nixpkgs.nixlore.dev> <485413.r3733779259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485413#discussion_r2750124357
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8726,6 +8726,8 @@ with pkgs;
>    mssql_jdbc = callPackage ../servers/sql/mssql/jdbc { };
>    jtds_jdbc = callPackage ../servers/sql/mssql/jdbc/jtds.nix { };
>  
> +  turingdb = callPackage ../by-name/tu/turingdb { };
> +

This is not needed for `pkgs/by-name`
