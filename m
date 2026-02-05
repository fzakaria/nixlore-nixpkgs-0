From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.angr: 9.2.193 -> 9.2.197
Date: Thu, 05 Feb 2026 23:14:47 +0000
Message-ID: <487341.rc2771548396@nixpkgs.nixlore.dev>
In-Reply-To: <487341.patch.9e3f5bcc5da2@nixpkgs.nixlore.dev>
References: <487341@nixpkgs.nixlore.dev> <487341.patch.9e3f5bcc5da2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487341#discussion_r2771548396
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyxdia/default.nix b/pkgs/development/python-modules/pyxdia/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +  fetchzip,
> +  fetchpatch,
> +  pytestCheckHook,
> +  setuptools,
> +  blink,
> +  pythonOlder,
> +}:
> +let

Any change that `xdia` could be splitted out? I guess would updating the future easier.
