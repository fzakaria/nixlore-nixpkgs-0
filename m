From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] home-assistant: 2026.11.3 -> 2026.12.0
Date: Fri, 04 Dec 2026 18:02:31 +0000
Message-ID: <596878.rc4803762416@nixpkgs.nixlore.dev>
In-Reply-To: <596878.patch.b5e4c5ea46bc@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev> <596878.patch.b5e4c5ea46bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878#discussion_r4803762416
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hap-python/default.nix b/pkgs/development/python-modules/hap-python/default.nix
> @@ -52,10 +63,10 @@ buildPythonPackage (finalAttrs: {
> [...]
> -  disabledTests = lib.optionals (pythonAtLeast "3.14") [
> -    # https://github.com/ikalchev/HAP-python/issues/490
> -    "test_start_from_sync"
> -  ];
> +  #disabledTests = lib.optionals (pythonAtLeast "3.14") [
> +  #  # https://github.com/ikalchev/HAP-python/issues/490
> +  #  "test_start_from_sync"
> +  #];

I assume this should be deleted?
