From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] splix: modernize
Date: Wed, 17 Dec 2025 15:40:15 +0000
Message-ID: <471596.rc2627564981@nixpkgs.nixlore.dev>
In-Reply-To: <471596.rc2627462705@nixpkgs.nixlore.dev>
References: <471596@nixpkgs.nixlore.dev> <471596.rc2627462705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471596#discussion_r2627564981
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/splix/package.nix b/pkgs/by-name/sp/splix/package.nix
> @@ -2,41 +2,38 @@
> [...]
>      pname = "splix-color-profiles";
> -    version = "unstable-2007-06-25";
> +    version = "0-unstable-2007-06-25";
>  
> -    src = fetchurl {
> -      url = "http://splix.ap2c.org/samsung_cms.tar.bz2";
> -      sha256 = "1156flics5m9m7a4hdmcc2nphbdyary6dfmbcrmsp9xb7ivsypdl";
> +    src = fetchzip {

> This is to better reflect that the source file should be extracted.

I've answered your questions already.

If you have more opinions about `fetchzip` please open a issue, otherwise this will fell under https://github.com/NixOS/nixpkgs/issues/387072.
