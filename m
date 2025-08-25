From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piliplus: init at 1.1.4.1
Date: Mon, 25 Aug 2025 05:08:54 +0000
Message-ID: <436676.rc2297126101@nixpkgs.nixlore.dev>
In-Reply-To: <436676.patch.7a7ffbfd6604@nixpkgs.nixlore.dev>
References: <436676@nixpkgs.nixlore.dev> <436676.patch.7a7ffbfd6604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436676#discussion_r2297126101
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/piliplus/package.nix b/pkgs/by-name/pi/piliplus/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +  inherit version;
> +
> +  src = fetchFromGitHub {
> +    owner = "bggRGjQaUbCoE";
> +    repo = "PiliPlus";
> +    tag = version;
> +    hash = "sha256-sJKYfRoNmArHBsaHN9pARH9G6RrkRnRXDd28g2SezeU=";
> +    leaveDotGit = true;

Honestly, we shouldn't be doing this. Since another comment indicates that `lib/scripts/build.sh` needs this, I think we can patch it out.
