From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gh-cherry-pick: 1.2.0 -> 1.3.1
Date: Fri, 24 Apr 2026 14:33:16 +0000
Message-ID: <508645.rc3138381464@nixpkgs.nixlore.dev>
In-Reply-To: <508645.patch.9e6862eadcd4@nixpkgs.nixlore.dev>
References: <508645@nixpkgs.nixlore.dev> <508645.patch.9e6862eadcd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508645#discussion_r3138381464
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh-cherry-pick/package.nix b/pkgs/by-name/gh/gh-cherry-pick/package.nix
> @@ -5,41 +5,31 @@
> [...]
> -    loguru
> -    trio
> -    typing-extensions
>    ];
>  
>    nativeCheckInputs = with python3Packages; [
>      pytestCheckHook
>      pytest

```suggestion
```
