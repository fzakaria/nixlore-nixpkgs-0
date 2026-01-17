From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kea: add option to include database CLI tools in PATH
Date: Sat, 17 Jan 2026 23:41:40 +0000
Message-ID: <480768.rc2701841158@nixpkgs.nixlore.dev>
In-Reply-To: <480768.rc2701231808@nixpkgs.nixlore.dev>
References: <480768@nixpkgs.nixlore.dev> <480768.rc2701231808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480768#discussion_r2701841158
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/kea/package.nix b/pkgs/by-name/ke/kea/package.nix
> @@ -20,13 +21,19 @@
>    krb5,
>    withMysql ? stdenv.buildPlatform.system == stdenv.hostPlatform.system,
>    libmysqlclient,
> +  mysql84,

That's probably fine for now, we just need to find out whether Kea upstream is aware.
