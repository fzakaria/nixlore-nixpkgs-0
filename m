From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libbluray: 1.3.4 -> 1.4.0
Date: Thu, 08 Jan 2026 02:42:37 +0000
Message-ID: <455710.rc2670669008@nixpkgs.nixlore.dev>
In-Reply-To: <455710.patch.a0b8c3e88ab5@nixpkgs.nixlore.dev>
References: <455710@nixpkgs.nixlore.dev> <455710.patch.a0b8c3e88ab5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455710#discussion_r2670669008
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libbluray/package.nix b/pkgs/by-name/li/libbluray/package.nix
> @@ -66,4 +70,11 @@ stdenv.mkDerivation rec {
>      maintainers = [ ];
>      platforms = platforms.unix;
>    };
> +
> +  passthru = {

fyi: meta should always come after passthru
