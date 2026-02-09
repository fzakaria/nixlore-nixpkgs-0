From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart-source: init
Date: Mon, 09 Feb 2026 02:20:32 +0000
Message-ID: <482877.rc2780308185@nixpkgs.nixlore.dev>
In-Reply-To: <482877.r3770885505@nixpkgs.nixlore.dev>
References: <482877@nixpkgs.nixlore.dev> <482877.r3770885505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482877#discussion_r2780308185
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dart/update.sh b/pkgs/development/compilers/dart/update.sh
> @@ -19,3 +19,5 @@ for system in $systems; do
>    hash=$(nix hash convert --to sri --hash-algo sha256 $(nix-prefetch-url $(nix eval --raw -f . dart.src.url --system "$system")))
>    update-source-version dart $latestVersion $hash --file=$MY_PATH/default.nix --system=$system --ignore-same-version --ignore-same-hash
>  done
> +
> +nix-update dart-source --version skip

What? Why can't we just have a separate update script?
