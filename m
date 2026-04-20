From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsCross.wasi32.buildPackages.rustc: fix build
Date: Mon, 20 Apr 2026 10:33:14 +0000
Message-ID: <463720.rc3109988290@nixpkgs.nixlore.dev>
In-Reply-To: <463720.rc3104840623@nixpkgs.nixlore.dev>
References: <463720@nixpkgs.nixlore.dev> <463720.rc3104840623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463720#discussion_r3109988290
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -11,6 +11,7 @@
>    llvmSharedForHost,
>    llvmSharedForTarget,
>    llvmPackages,
> +  runCommand,

Thanks, leftover from the previous iteration of this PR. Removed.
