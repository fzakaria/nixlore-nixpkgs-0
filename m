From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_8: Add crucial packages to the standard shell environment
Date: Wed, 18 Feb 2026 19:57:48 +0000
Message-ID: <489519.rc2824188927@nixpkgs.nixlore.dev>
In-Reply-To: <489519.rc2817836907@nixpkgs.nixlore.dev>
References: <489519@nixpkgs.nixlore.dev> <489519.rc2817836907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489519#discussion_r2824188927
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bazel_8/package.nix b/pkgs/by-name/ba/bazel_8/package.nix
> @@ -77,6 +77,7 @@ let
>      #        ],
>      #     )
>      [
> +      bash

I have seen it a bunch of times, e.g. with the OpenROAD test above (that hits both, the `python3` and the `bash` problem

So even with python3 enabled but no bash, the following will fail:

```
bazel test -c opt //src/gpl/test:simple08
```
