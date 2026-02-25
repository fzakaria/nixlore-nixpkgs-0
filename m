From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.inscriptis: fix build-system
Date: Wed, 25 Feb 2026 00:00:42 +0000
Message-ID: <493722.rc2850124456@nixpkgs.nixlore.dev>
In-Reply-To: <493722.rc2849968793@nixpkgs.nixlore.dev>
References: <493722@nixpkgs.nixlore.dev> <493722.rc2849968793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493722#discussion_r2850124456
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/inscriptis/default.nix b/pkgs/development/python-modules/inscriptis/default.nix
> @@ -33,8 +34,11 @@ buildPythonPackage rec {
>      fastapi
>      httpx
>      pytestCheckHook
> +    pytest-cov

Thanks, wasn't aware of pytest-cov-stub!
I pushed a fixed version.
