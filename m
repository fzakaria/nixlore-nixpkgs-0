From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsCross.wasi32.buildPackages.rustc: fix build
Date: Sat, 18 Apr 2026 08:05:56 +0000
Message-ID: <463720.rc3104840623@nixpkgs.nixlore.dev>
In-Reply-To: <463720.patch.45e3996b16cb@nixpkgs.nixlore.dev>
References: <463720@nixpkgs.nixlore.dev> <463720.patch.45e3996b16cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463720#discussion_r3104840623
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -11,6 +11,7 @@
>    llvmSharedForHost,
>    llvmSharedForTarget,
>    llvmPackages,
> +  runCommand,

This is not used.
