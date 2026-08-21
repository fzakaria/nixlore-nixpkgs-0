From: "zinzilulo" <zinzilulo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnat{13, 14, 15, 16}, gprbuild, gprbuild-boot, gnatcoll, gpr2, alire, gnatprove: fix build on aarch64-darwin
Date: Fri, 21 Aug 2026 04:44:36 +0000
Message-ID: <539937.rc3827323720@nixpkgs.nixlore.dev>
In-Reply-To: <539937.rc3734807795@nixpkgs.nixlore.dev>
References: <539937@nixpkgs.nixlore.dev> <539937.rc3734807795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539937#discussion_r3827323720
X-GitHub-Login: zinzilulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ada-modules/gprbuild/boot.nix b/pkgs/development/ada-modules/gprbuild/boot.nix
> @@ -79,13 +82,61 @@ stdenv.mkDerivation {
> [...]
> +
>    installPhase = ''
>      runHook preInstall
>  
> -    ./bootstrap.sh \
> -      --with-xmlada=${xmlada.src} \
> -      --with-kb=${gprConfigKbSrc} \
> -      --prefix=$out

Thank you both for your input. I reverted to using upstream scripts in the new version.
