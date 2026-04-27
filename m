From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php85Extensions.grpc: unbreak for PHP 8.5
Date: Mon, 27 Apr 2026 21:36:14 +0000
Message-ID: <514008.rc3150320721@nixpkgs.nixlore.dev>
In-Reply-To: <514008.patch.0c4e77908e12@nixpkgs.nixlore.dev>
References: <514008@nixpkgs.nixlore.dev> <514008.patch.0c4e77908e12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514008#discussion_r3150320721
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/grpc/default.nix b/pkgs/development/php-packages/grpc/default.nix
> @@ -27,6 +27,6 @@ buildPecl {
>      homepage = "https://github.com/grpc/grpc/tree/master/src/php/ext/grpc";
>      license = lib.licenses.asl20;
>      teams = [ lib.teams.php ];
> -    broken = lib.versionAtLeast php.version "8.5";
> +    # grpc >= 1.80.0 supports PHP 8.5

I think you can remove the comment, it's not really needed
