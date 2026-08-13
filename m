From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] direvent: Fix on Darwin
Date: Thu, 13 Aug 2026 18:55:54 +0000
Message-ID: <523471.rc3778249720@nixpkgs.nixlore.dev>
In-Reply-To: <523471.patch.2993c6d9a381@nixpkgs.nixlore.dev>
References: <523471@nixpkgs.nixlore.dev> <523471.patch.2993c6d9a381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523471#discussion_r3778249720
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/direvent/package.nix b/pkgs/by-name/di/direvent/package.nix
> @@ -2,6 +2,8 @@
>    lib,
>    stdenv,
>    fetchurl,
> +  autoreconfHook,
> +  m4,

```suggestion
```

LGTM otherwise.
