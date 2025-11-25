From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isoimagewriter: drop
Date: Tue, 25 Nov 2025 17:25:23 +0000
Message-ID: <464993.rc2560838957@nixpkgs.nixlore.dev>
In-Reply-To: <464993.rc2560835772@nixpkgs.nixlore.dev>
References: <464993@nixpkgs.nixlore.dev> <464993.rc2560835772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464993#discussion_r2560838957
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
> @@ -76,8 +76,6 @@ makeScopeWithSplicing' {
>  
>          futuresql = callPackage ../development/libraries/futuresql { };
>  
> -        qgpgme = callPackage ../development/libraries/gpgme { };

Yes, I added another commit for that cause I thought isoimagewriter was its last user. I guess I was wrong.
