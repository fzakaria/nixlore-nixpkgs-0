From: "knightfemale" <knightfemale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.lark-oapi: init at 1.6.8
Date: Sun, 14 Jun 2026 13:46:39 +0000
Message-ID: <531542.rc3409632418@nixpkgs.nixlore.dev>
In-Reply-To: <531542.rc3409366075@nixpkgs.nixlore.dev>
References: <531542@nixpkgs.nixlore.dev> <531542.rc3409366075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531542#discussion_r3409632418
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lark-oapi/default.nix b/pkgs/development/python-modules/lark-oapi/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  requests,
> +  requests-toolbelt,
> +  pycryptodome,
> +  websockets,
> +  httpx,
> +}:
> +
> +buildPythonPackage rec {

Switched to `buildPythonPackage (finalAttrs: { ... })`.
