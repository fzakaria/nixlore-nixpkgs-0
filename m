From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qt6Packages.pyotherside: init at 1.6.2
Date: Fri, 10 Apr 2026 19:54:11 +0000
Message-ID: <504125.rc3066457881@nixpkgs.nixlore.dev>
In-Reply-To: <504125.rc3066350436@nixpkgs.nixlore.dev>
References: <504125@nixpkgs.nixlore.dev> <504125.rc3066350436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504125#discussion_r3066457881
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pyotherside/default.nix b/pkgs/development/libraries/pyotherside/default.nix
> @@ -39,6 +46,30 @@ stdenv.mkDerivation rec {
>    patches = [ ./qml-path.patch ];
>    installTargets = [ "sub-src-install_subtargets" ];
>  
> +  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
> +
> +  checkPhase = ''

They're package tests. This is normal, in Python packaging and outside of it.
