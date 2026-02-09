From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poezio: 0.14 -> 0.15.1
Date: Mon, 09 Feb 2026 01:28:23 +0000
Message-ID: <484918.rc2780207352@nixpkgs.nixlore.dev>
In-Reply-To: <484918.patch.652ea0400db8@nixpkgs.nixlore.dev>
References: <484918@nixpkgs.nixlore.dev> <484918.patch.652ea0400db8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484918#discussion_r2780207352
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/poezio/package.nix b/pkgs/by-name/po/poezio/package.nix
> @@ -32,6 +32,7 @@ python3.pkgs.buildPythonApplication rec {
>      pyinotify
>      setuptools
>      slixmpp
> +    sphinx

should be in build-system: https://codeberg.org/poezio/poezio/src/tag/v0.15.1/pyproject.toml#L61
