From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.zha: 1.1.2 -> 1.3.0
Date: Tue, 05 May 2026 15:57:44 +0000
Message-ID: <515610.rc3189843273@nixpkgs.nixlore.dev>
In-Reply-To: <515610.rc3175716347@nixpkgs.nixlore.dev>
References: <515610@nixpkgs.nixlore.dev> <515610.rc3175716347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515610#discussion_r3189843273
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zigpy-zboss/default.nix b/pkgs/development/python-modules/zigpy-zboss/default.nix
> @@ -68,6 +68,13 @@ buildPythonPackage rec {
>      "tests/application/test_startup.py"
>      "tests/application/test_zdo_requests.py"
>      "tests/application/test_zigpy_callbacks.py"
> +    # This hasn't been updated in 2 years, and we're getting new failing tests. Best I can do for now is disable them.

We can drop zigpy-zboss once breaking changes are allowed again: https://github.com/NixOS/nixpkgs/issues/503391
