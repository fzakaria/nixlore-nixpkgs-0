From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] glitchtip: 5.2.1 -> 6.0.9 -> 6.1.4
Date: Sun, 08 Mar 2026 00:12:40 +0000
Message-ID: <497264.rc2900862248@nixpkgs.nixlore.dev>
In-Reply-To: <497264.patch.36ea75a27788@nixpkgs.nixlore.dev>
References: <497264@nixpkgs.nixlore.dev> <497264.patch.36ea75a27788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497264#discussion_r2900862248
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-extensions/default.nix b/pkgs/development/python-modules/django-extensions/default.nix
> @@ -36,6 +36,10 @@ buildPythonPackage rec {
>      hash = "sha256-WgO/bDe4anQCc1q2Gdq3W70yDqDgmsvn39Qf9ZNVXuE=";
>    };
>  
> +  patches = lib.optionals (lib.versionAtLeast django.version "6.0") [
> +    ./django_6-compat.diff
> +  ];

Where does the patch come from? If you pulled it from upstream add a reference. If you have created it yourself submit it upstream and add a reference.
