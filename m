From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.pyleri: 1.4.3 -> 1.5.0
Date: Sun, 28 Jun 2026 14:54:51 +0000
Message-ID: <461717.rc3488062193@nixpkgs.nixlore.dev>
In-Reply-To: <461717.patch.67190d47f434@nixpkgs.nixlore.dev>
References: <461717@nixpkgs.nixlore.dev> <461717.patch.67190d47f434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461717#discussion_r3488062193
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyleri/default.nix b/pkgs/development/python-modules/pyleri/default.nix
> @@ -2,22 +2,19 @@
> [...]
> -  disabled = pythonOlder "3.7";
> -
>    src = fetchFromGitHub {
>      owner = "cesbit";
>      repo = "pyleri";
> -    tag = version;
> +    tag = "v${version}";
>      hash = "sha256-4t+6wtYzJbmL0TB/OXr89uZ2s8DeGlUdWwHd4YPsCW0=";

You didn't update the hash: https://github.com/NixOS/nixpkgs/pull/536331
