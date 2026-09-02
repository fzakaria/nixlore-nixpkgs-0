From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Wed, 02 Sep 2026 02:57:57 +0000
Message-ID: <557896.rc3910311747@nixpkgs.nixlore.dev>
In-Reply-To: <557896.rc3899911769@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev> <557896.rc3899911769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#discussion_r3910311747
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/sw/swift/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift/package.nix
> @@ -0,0 +1,244 @@
> [...]
> +    inherit swiftc swift-driver;
> +    tests = lib.packagesFromDirectoryRecursive {
> +      inherit callPackage;
> +      directory = ./tests;
> +    };
> +
> +    # Swift libraries are installed in `lib` to make it easier to use Nixpkgs tooling with them.
> +    swiftLibSubDir = "lib";

Fixed. Not sure what happened here. I guess I keyed them instead of copying.
