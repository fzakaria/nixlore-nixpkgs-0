From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icdiff: 2.0.8-unstable-2025-11-11 -> release-2.0.9
Date: Tue, 20 Jan 2026 19:01:25 +0000
Message-ID: <479247.rc2709699838@nixpkgs.nixlore.dev>
In-Reply-To: <479247.patch.7af1ac8b7c34@nixpkgs.nixlore.dev>
References: <479247@nixpkgs.nixlore.dev> <479247.patch.7af1ac8b7c34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479247#discussion_r2709699838
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/icdiff/default.nix b/pkgs/development/python-modules/icdiff/default.nix
> @@ -16,27 +16,19 @@ in
> [...]
>      owner = "jeffkaufman";
>      repo = "icdiff";
> -    rev = "ee4643ae3976ca023dab534eb59b911f16f762ac";
> -    hash = "sha256-XV88WjZDc2NSQ5CEahr8KXLXrBACvIWOavMUPeoPGOw=";
> -    leaveDotGit = true;
> +    tag = "release-${version}";
> +    hash = "sha256-ykQLF2b47RZSlrJXYpZ03evhpcGfVyTYwpO2UbmWqrY=";
> +    deepClone = true;

I don't think this is needed. I'm removing it in https://github.com/NixOS/nixpkgs/pull/482036
