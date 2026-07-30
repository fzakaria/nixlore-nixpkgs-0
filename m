From: "bitbloxhub" <bitbloxhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] skawarePackages: simplify/modernize packaging and use pkg-config
Date: Thu, 30 Jul 2026 21:10:19 +0000
Message-ID: <545714.rc3686266212@nixpkgs.nixlore.dev>
In-Reply-To: <545714.rc3661804629@nixpkgs.nixlore.dev>
References: <545714@nixpkgs.nixlore.dev> <545714.rc3661804629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545714#discussion_r3686266212
X-GitHub-Login: bitbloxhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/skaware-packages/build-skaware-package.nix b/pkgs/development/skaware-packages/build-skaware-package.nix
> @@ -26,21 +24,18 @@
> [...]
> +  postInstall ? "",
>    # : passthru arguments (e.g. tests)
>    passthru ? { },
> -  # : attributes to be merged into meta
> -  broken ? false,
> -}:
> +  ...
> +}@attrs:

done
