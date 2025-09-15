From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: fix superfluous use of pname
Date: Mon, 15 Sep 2025 21:59:56 +0000
Message-ID: <441345.rc2350215633@nixpkgs.nixlore.dev>
In-Reply-To: <441345.patch.693d7a42d39c@nixpkgs.nixlore.dev>
References: <441345@nixpkgs.nixlore.dev> <441345.patch.693d7a42d39c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441345#discussion_r2350215633
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/duckmarines/default.nix b/pkgs/games/duckmarines/default.nix
> @@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
>  
>    desktopItem = makeDesktopItem {
>      name = "duckmarines";
> -    exec = pname;
> +    exec = "duckmarines";

Don't the usages of `pname` in `src` below count as superfluous too?
