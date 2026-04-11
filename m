From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qt6Packages.pyotherside: init at 1.6.2
Date: Sat, 11 Apr 2026 02:22:17 +0000
Message-ID: <504125.rc3067422187@nixpkgs.nixlore.dev>
In-Reply-To: <504125.patch.02bfcdf263a0@nixpkgs.nixlore.dev>
References: <504125@nixpkgs.nixlore.dev> <504125.patch.02bfcdf263a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504125#discussion_r3067422187
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
> @@ -150,6 +150,8 @@ makeScopeWithSplicing' {
>  
>          pulseaudio-qt = callPackage ../development/libraries/pulseaudio-qt { };
>  
> +        pyotherside = callPackage ../development/libraries/pyotherside { };

I think especially k900 would appreciate it, if we only add it for qt6.
