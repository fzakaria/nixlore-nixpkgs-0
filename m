From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.niquests: fix build on darwin
Date: Sun, 14 Jun 2026 06:48:29 +0000
Message-ID: <531566.rc3409140000@nixpkgs.nixlore.dev>
In-Reply-To: <531566.patch.ec544c110d4a@nixpkgs.nixlore.dev>
References: <531566@nixpkgs.nixlore.dev> <531566.patch.ec544c110d4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531566#discussion_r3409140000
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/niquests/default.nix b/pkgs/development/python-modules/niquests/default.nix
> @@ -3,6 +3,7 @@
>    buildPythonPackage,
>    charset-normalizer,
>    cryptography,
> +  certifi,

whats up with this new arg?
