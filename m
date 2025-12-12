From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.{coal,pinocchio,example-robot-data,ndcurves,tsid,crocoddyl,aligator,mim-solvers}: allow to opt-out of standalone setup
Date: Fri, 12 Dec 2025 07:45:30 +0000
Message-ID: <457543.rc2613253324@nixpkgs.nixlore.dev>
In-Reply-To: <457543.patch.458fade3bdea@nixpkgs.nixlore.dev>
References: <457543@nixpkgs.nixlore.dev> <457543.patch.458fade3bdea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457543#discussion_r2613253324
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aligator/default.nix b/pkgs/development/python-modules/aligator/default.nix
> @@ -12,26 +12,29 @@
>    python,
>    matplotlib,
>    pytest,
> +
> +  standalone ? true,

I'd suggest renaming `standalone` to `buildStandalone` in camelCase to distinguish the flag from package names in kebab-case. Otherwise, LGTM.
