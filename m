From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] various: remove unused/explicit nettle dependency
Date: Tue, 08 Dec 2026 15:32:19 +0000
Message-ID: <599239.rc4843215552@nixpkgs.nixlore.dev>
In-Reply-To: <599239.rc4841738306@nixpkgs.nixlore.dev>
References: <599239@nixpkgs.nixlore.dev> <599239.rc4841738306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599239#discussion_r4843215552
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mir/common.nix b/pkgs/servers/mir/common.nix
> @@ -165,7 +164,6 @@ stdenv.mkDerivation (
>        yaml-cpp
>        lttng-ust
>        libgbm
> -      nettle

Thanks. Change to `mir*` looks good to me now.
