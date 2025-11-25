From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isoimagewriter: drop
Date: Tue, 25 Nov 2025 17:37:27 +0000
Message-ID: <464993.rc2560874433@nixpkgs.nixlore.dev>
In-Reply-To: <464993.rc2560835772@nixpkgs.nixlore.dev>
References: <464993@nixpkgs.nixlore.dev> <464993.rc2560835772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464993#discussion_r2560874433
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
> @@ -76,8 +76,6 @@ makeScopeWithSplicing' {
>  
>          futuresql = callPackage ../development/libraries/futuresql { };
>  
> -        qgpgme = callPackage ../development/libraries/gpgme { };

There should actually be very little left of that, I think. I'm hoping to clear out all of KF5 by 26.05, though that largely depends on Krita...
