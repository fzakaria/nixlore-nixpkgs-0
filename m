From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_8: Add crucial packages to the standard shell environment
Date: Tue, 24 Feb 2026 21:51:12 +0000
Message-ID: <489519.rc2849727614@nixpkgs.nixlore.dev>
In-Reply-To: <489519.patch.1b7bce453595@nixpkgs.nixlore.dev>
References: <489519@nixpkgs.nixlore.dev> <489519.patch.1b7bce453595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489519#discussion_r2849727614
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bazel_8/package.nix b/pkgs/by-name/ba/bazel_8/package.nix
> @@ -77,6 +77,7 @@ let
>      #        ],
>      #     )
>      [
> +      bash

```suggestion
      bash # skylib run_binary build action won't be able to run bash script files without bash in default path
```
but not a hard requirement, just trying to document reasoning a bit
