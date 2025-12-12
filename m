From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.{coal,pinocchio,example-robot-data,ndcurves,tsid,crocoddyl,aligator,mim-solvers}: allow to opt-out of standalone setup
Date: Fri, 12 Dec 2025 08:18:32 +0000
Message-ID: <457543.rc2613340321@nixpkgs.nixlore.dev>
In-Reply-To: <457543.rc2613253324@nixpkgs.nixlore.dev>
References: <457543@nixpkgs.nixlore.dev> <457543.rc2613253324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457543#discussion_r2613340321
X-GitHub-Login: nim65s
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

Ok, thanks !
