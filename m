From: "ser" <ser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wal-g: version update and major refactoring to allow handling of other databases
Date: Thu, 16 Jul 2026 02:15:07 +0000
Message-ID: <497414.rc3592156435@nixpkgs.nixlore.dev>
In-Reply-To: <497414.rc3276875042@nixpkgs.nixlore.dev>
References: <497414@nixpkgs.nixlore.dev> <497414.rc3276875042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497414#discussion_r3592156435
X-GitHub-Login: ser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wal-g-pg/package.nix b/pkgs/by-name/wa/wal-g-pg/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +  wal-g-pg = buildGoModule (
> +    finalAttrs:
> +    wal-g-common finalAttrs
> +    // {
> +      pname = "wal-g-pg";
> +      subPackages = [ "main/pg" ];
> +
> +      ldflags = [

sorry @SuperSandro2000 it do not get this comment, what is doubled?
