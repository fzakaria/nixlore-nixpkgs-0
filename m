From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wslink: 2.5.0 -> 2.5.7
Date: Thu, 21 May 2026 15:25:08 +0000
Message-ID: <522665.rc3282335627@nixpkgs.nixlore.dev>
In-Reply-To: <522665.patch.83e8d505ba5c@nixpkgs.nixlore.dev>
References: <522665@nixpkgs.nixlore.dev> <522665.patch.83e8d505ba5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522665#discussion_r3282335627
X-GitHub-Login: qbisi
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

I would like the order they appear in recipe but lib first. 
Is  Alphabetical order more welcomed in nixpkgs?
