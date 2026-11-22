From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.microhs: 0.15.4.0 -> 0.16.8.0
Date: Sun, 22 Nov 2026 23:11:27 +0000
Message-ID: <570645.rc4660490658@nixpkgs.nixlore.dev>
In-Reply-To: <570645.rc4660485412@nixpkgs.nixlore.dev>
References: <570645@nixpkgs.nixlore.dev> <570645.rc4660485412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570645#discussion_r4660490658
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/microhs/cpphs.nix b/pkgs/development/compilers/microhs/cpphs.nix
> @@ -35,6 +35,7 @@ stdenv.mkDerivation (
>  
>        mkdir -p bin generated
>        touch cpphssrc/malcolm-wallace-universe/.git targets.conf
> +      cp ${microhs}/lib/mcabal/${microhs.haskellCompilerName}/packages/${microhs.haskellCompilerName}/data/mhs.conf mhs.conf

Never mind, rereading this, this is less important. It would save a tiny amount of data copying but that's about it.
