From: "tree-sapii" <tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qt6Packages.pyotherside: init at 1.6.2
Date: Fri, 10 Apr 2026 20:08:06 +0000
Message-ID: <504125.rc3066519505@nixpkgs.nixlore.dev>
In-Reply-To: <504125.rc3066328768@nixpkgs.nixlore.dev>
References: <504125@nixpkgs.nixlore.dev> <504125.rc3066328768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504125#discussion_r3066519505
X-GitHub-Login: tree-sapii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pyotherside/default.nix b/pkgs/development/libraries/pyotherside/default.nix
> @@ -75,5 +75,6 @@ stdenv.mkDerivation rec {
>      homepage = "https://thp.io/2011/pyotherside/";
>      license = lib.licenses.isc;
>      maintainers = [ lib.maintainers.mic92 ];
> +    platforms = lib.platforms.unix ++ lib.platforms.windows;

Ohh, nvm, ++ is the list concat operator which I believed would end up in evaluating to `[ lib.platforms.unix lib.platforms.windows ]` but I just found they are 2 lists themselves.
