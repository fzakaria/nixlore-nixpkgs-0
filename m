From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qt6Packages.pyotherside: init at 1.6.2
Date: Sat, 11 Apr 2026 11:23:09 +0000
Message-ID: <504125.rc3067937843@nixpkgs.nixlore.dev>
In-Reply-To: <504125.rc3067422187@nixpkgs.nixlore.dev>
References: <504125@nixpkgs.nixlore.dev> <504125.rc3067422187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504125#discussion_r3067937843
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
> @@ -150,6 +150,8 @@ makeScopeWithSplicing' {
>  
>          pulseaudio-qt = callPackage ../development/libraries/pulseaudio-qt { };
>  
> +        pyotherside = callPackage ../development/libraries/pyotherside { };

It's already packaged for Qt5, and has in-tree users of the Qt5 version. I'm not freshly packaging `pyotherside` in general, just moving the existing one to the Qt5 scope so I can init a Qt6 version of it.
