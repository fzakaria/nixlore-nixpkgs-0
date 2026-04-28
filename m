From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/firefox-syncserver: add PostgreSQL backend support
Date: Tue, 28 Apr 2026 09:56:33 +0000
Message-ID: <501943.rc3153128903@nixpkgs.nixlore.dev>
In-Reply-To: <501943.rc3053576918@nixpkgs.nixlore.dev>
References: <501943@nixpkgs.nixlore.dev> <501943.rc3053576918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501943#discussion_r3153128903
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/syncstorage-rs/package.nix b/pkgs/by-name/sy/syncstorage-rs/package.nix
> @@ -1,14 +1,18 @@
> [...]
>    libmysqlclient,
> +  libpq,
> +  openssl,
>    makeBinaryWrapper,
>    lib,
>    nix-update-script,
>    nixosTests,
> +  dbBackend ? "mysql",

On second thought, that would make sure we most definitely cache both variants.
