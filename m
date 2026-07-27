From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.textual-slider: 91e64baf -> 0.2.0 (fix build of isponsorblocktv)
Date: Mon, 27 Jul 2026 04:32:07 +0000
Message-ID: <545790.rc3654416674@nixpkgs.nixlore.dev>
In-Reply-To: <545790.patch.ba38f3abdc66@nixpkgs.nixlore.dev>
References: <545790@nixpkgs.nixlore.dev> <545790.patch.ba38f3abdc66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545790#discussion_r3654416674
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textual-slider/default.nix b/pkgs/development/python-modules/textual-slider/default.nix
> @@ -13,8 +13,8 @@ buildPythonPackage {
>    src = fetchFromGitHub {
>      owner = "TomJGooding";
>      repo = "textual-slider";
> -    rev = "91e64bafe3aa72f8d875e76b437d6af9320e039e";
> -    hash = "sha256-lwN7igiEB8uC9e7qBSVLuKCpF41+Ni7ZJ3cVK19cEY8=";
> +    tag = "v0.2.0";

```suggestion
    tag = "v${finalAttrs.version}";
```
