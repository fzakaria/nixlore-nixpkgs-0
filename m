From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.woob: modernize
Date: Thu, 20 Aug 2026 11:10:30 +0000
Message-ID: <554591.rc3820976724@nixpkgs.nixlore.dev>
In-Reply-To: <554591.rc3819391628@nixpkgs.nixlore.dev>
References: <554591@nixpkgs.nixlore.dev> <554591.rc3819391628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554591#discussion_r3820976724
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/woob/default.nix b/pkgs/development/python-modules/woob/default.nix
> @@ -73,17 +73,12 @@ buildPythonPackage rec {
> [...]
>    meta = {
> -    changelog = "https://gitlab.com/woob/woob/-/blob/${src.rev}/ChangeLog";
> +    changelog = "https://gitlab.com/woob/woob/-/blob/${finalAttrs.src.rev}/ChangeLog";
>      description = "Collection of applications and APIs to interact with websites";
>      mainProgram = "woob";
>      homepage = "https://woob.tech";
>      license = lib.licenses.lgpl3Plus;
>      maintainers = with lib.maintainers; [ DamienCassou ];

I don't use it either; just making my rounds through Nixpkgs to clean things up!
