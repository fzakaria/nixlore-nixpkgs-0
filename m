From: "Geobert" <Geobert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darktable: 5.4.1 -> 5.6.0
Date: Fri, 26 Jun 2026 12:59:38 +0000
Message-ID: <534312.rc3481523948@nixpkgs.nixlore.dev>
In-Reply-To: <534312.rc3481456772@nixpkgs.nixlore.dev>
References: <534312@nixpkgs.nixlore.dev> <534312.rc3481456772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534312#discussion_r3481523948
X-GitHub-Login: Geobert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/darktable/package.nix b/pkgs/by-name/da/darktable/package.nix
> @@ -2,6 +2,7 @@
>    lib,
>    stdenv,
>    fetchurl,
> +  withAi ? false,

Maintainer said that he/she will give up on maintaining the package if default to true so let’s keep it on false. It is easy enough to activate
