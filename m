From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prideflag: init at 0-unstable-2022-08-10
Date: Sun, 27 Sep 2026 16:15:48 +0000
Message-ID: <566770.rc4116041334@nixpkgs.nixlore.dev>
In-Reply-To: <566770.rc4116035347@nixpkgs.nixlore.dev>
References: <566770@nixpkgs.nixlore.dev> <566770.rc4116035347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566770#discussion_r4116041334
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prideflag/package.nix b/pkgs/by-name/pr/prideflag/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  pname = "prideflag";
> +  version = "0-unstable-2022-08-10";
> +
> +  src = fetchFromGitHub {
> +    owner = "CharlotteCross1998";
> +    repo = "prideflags";
> +    rev = "968fd9a89b67bd1675da86ef955e728f828a6060";
> +    sha256 = "sha256-jiA9c+8VkaULLAFFrK+XF3VV/bRoKFm37iA9H3ZmZRA=";

Just another modernization that's missing from the package this was based on! :)
