From: "RaHoni" <RaHoni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jameica: 2.10.5 -> 2.12.0
Date: Mon, 03 Nov 2025 16:05:41 +0000
Message-ID: <457801.rc2487026271@nixpkgs.nixlore.dev>
In-Reply-To: <457801.rc2486988948@nixpkgs.nixlore.dev>
References: <457801@nixpkgs.nixlore.dev> <457801.rc2486988948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457801#discussion_r2487026271
X-GitHub-Login: RaHoni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jameica/package.nix b/pkgs/by-name/ja/jameica/package.nix
> @@ -50,8 +48,8 @@ stdenv.mkDerivation rec {
>    src = fetchFromGitHub {
>      owner = "willuhn";
>      repo = "jameica";
> -    rev = "V_${builtins.replaceStrings [ "." ] [ "_" ] _version}_BUILD_${_build}";
> -    hash = "sha256-xzSyq5Cse/TCzyb/eQNZyQS/I3mcPsvzWk3VjZg95gE=";
> +    rev = "b74b160643b18171d2d185b80b60e82a02a75898";

At the website under https://www.willuhn.de/products/jameica/dev.php the git Repos are linked and after asking at [homebanking-hilfe.de](https://homebanking-hilfe.de/forum/topic.php?p=181414#real181414) if there is going to be a new Tag. The dev answered that they are now branches in the repo [Post from the dev](https://homebanking-hilfe.de/forum/topic.php?p=181416#real181416) and this rev is the newest Commit in the 2.12.0 branch. https://github.com/willuhn/jameica/tree/2.12.0 
Is this answer enough or do I need to comment that in the code somehow
