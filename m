From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wslink: 2.5.0 -> 2.5.7
Date: Sun, 24 May 2026 00:58:50 +0000
Message-ID: <522665.rc3293701314@nixpkgs.nixlore.dev>
In-Reply-To: <522665.rc3282335627@nixpkgs.nixlore.dev>
References: <522665@nixpkgs.nixlore.dev> <522665.rc3282335627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522665#discussion_r3293701314
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wslink/default.nix b/pkgs/development/python-modules/wslink/default.nix
> @@ -1,33 +1,26 @@
> [...]
> +  cryptography,
>    fetchFromGitHub,
> -  setuptools,
> -  aiohttp,
> +  hatchling,
>    msgpack,
> -  cryptography,
>  }:

There is no tooling available that can do that or do it in the way (grouped with comments) as described in the Nixpkgs manual. Alphabetical ordering is present in a lot of editors.
