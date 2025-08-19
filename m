From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: move to by-name part 3
Date: Tue, 19 Aug 2025 19:40:27 +0000
Message-ID: <434924.rc2286168728@nixpkgs.nixlore.dev>
In-Reply-To: <434924.patch.890d03374fed@nixpkgs.nixlore.dev>
References: <434924@nixpkgs.nixlore.dev> <434924.patch.890d03374fed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434924#discussion_r2286168728
X-GitHub-Login: Frontear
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

This would break existing in-place overrides due to the attribute name changing. Is that something we are concerned about?
