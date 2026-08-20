From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.woob: modernize
Date: Thu, 20 Aug 2026 07:14:06 +0000
Message-ID: <554591.rc3819391628@nixpkgs.nixlore.dev>
In-Reply-To: <554591.patch.fcd11eacda19@nixpkgs.nixlore.dev>
References: <554591@nixpkgs.nixlore.dev> <554591.patch.fcd11eacda19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554591#discussion_r3819391628
X-GitHub-Login: DamienCassou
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

you may want to replace my name with your if you use woob. I don't anymore.
