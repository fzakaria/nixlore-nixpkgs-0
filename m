From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.soundcloud-v2: 1.6.2 -> 1.7.0
Date: Sun, 26 Apr 2026 13:43:57 +0000
Message-ID: <513666.rc3143566681@nixpkgs.nixlore.dev>
In-Reply-To: <513666.patch.8297341934e9@nixpkgs.nixlore.dev>
References: <513666@nixpkgs.nixlore.dev> <513666.patch.8297341934e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513666#discussion_r3143566681
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/soundcloud-v2/default.nix b/pkgs/development/python-modules/soundcloud-v2/default.nix
> @@ -26,6 +27,7 @@ buildPythonPackage (finalAttrs: {
>      dacite
>      python-dateutil
>      requests

```suggestion
```

Can we remove requests as well?

It was removed as a dependency upstream: https://github.com/7x11x13/soundcloud.py/compare/v1.6.2...v1.7.0
