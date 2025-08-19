From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: move to by-name part 3
Date: Tue, 19 Aug 2025 22:32:02 +0000
Message-ID: <434924.rc2286492799@nixpkgs.nixlore.dev>
In-Reply-To: <434924.rc2286168728@nixpkgs.nixlore.dev>
References: <434924@nixpkgs.nixlore.dev> <434924.rc2286168728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434924#discussion_r2286492799
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jm/jmol/package.nix b/pkgs/by-name/jm/jmol/package.nix
> @@ -4,7 +4,7 @@
>    fetchurl,
>    unzip,
>    makeDesktopItem,
> -  jre,
> +  jre8,

no because every package change/update would be a breaking change if we measured it like this
