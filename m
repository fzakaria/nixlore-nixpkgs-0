From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deco: fix build
Date: Wed, 23 Jul 2025 13:50:41 +0000
Message-ID: <426954.rc2225686498@nixpkgs.nixlore.dev>
In-Reply-To: <426954.rc2225611363@nixpkgs.nixlore.dev>
References: <426954@nixpkgs.nixlore.dev> <426954.rc2225611363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426954#discussion_r2225686498
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deco/package.nix b/pkgs/by-name/de/deco/package.nix
> @@ -9,13 +9,13 @@
> [...]
>    src = fetchFromGitHub {
> -    owner = "ebzzry";
> +    owner = "vedainc";
>      repo = "deco";
> -    rev = "dd8ec7905bc85d085eb2ee3bddabea451054288c";
> -    sha256 = "sha256-/3GeNvWOCRPOYTUbodXDUxR5QVDEyx6x2Jt5PxsPdvk=";
> +    rev = "2fd28241ed28c07b9d641061d4e1bf3cacfcc7a0";
> +    sha256 = "sha256-kjXEvgYO1p/dX9nXQ3HHcXmJdtxDM6xzKqDQu3yM4Tw=";

guyc@guyc:/home/guyc/nixpkgs$ nix-build -A deco
/nix/store/61jjpmnnhdlygqfqaxzbq483j5h40cxc-deco-unstable-2025-07-07
guyc@guyc:/home/guyc/nixpkgs$ ./result/bin/deco
/nix/store/8yxq992yn9gfpg9xy6hcj2ws0bsizz6q-scsh-0.7-unstable-2024-03-09/bin/scsh: No such file or directory
guyc@guyc:/home/guyc/nixpkgs$ nix-build -A scsh
/nix/store/8yxq992yn9gfpg9xy6hcj2ws0bsizz6q-scsh-0.7-unstable-2024-03-09
guyc@guyc:/home/guyc/nixpkgs$ ./result/bin/scsh
./result/bin/scsh: No such file or directory
