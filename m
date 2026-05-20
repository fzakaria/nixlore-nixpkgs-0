From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wal-g: version update and major refactoring to allow handling of other databases
Date: Wed, 20 May 2026 20:10:54 +0000
Message-ID: <497414.rc3276866699@nixpkgs.nixlore.dev>
In-Reply-To: <497414.patch.c0a5becb87dd@nixpkgs.nixlore.dev>
References: <497414@nixpkgs.nixlore.dev> <497414.patch.c0a5becb87dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497414#discussion_r3276866699
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wal-g-pg/package.nix b/pkgs/by-name/wa/wal-g-pg/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +      '';
> +
> +      meta = {
> +        homepage = "https://github.com/wal-g/wal-g";
> +        license = lib.licenses.asl20;
> +        description = "Archival restoration tool for MySQL";
> +        mainProgram = "wal-g-mysql";
> +        maintainers = [ ];

Do you want to maintain this package?
