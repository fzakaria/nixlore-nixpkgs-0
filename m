From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.graphemeu: init at 0.10.0, python3Packages.grapheme: remove
Date: Mon, 16 Feb 2026 01:58:04 +0000
Message-ID: <473415.rc2810365677@nixpkgs.nixlore.dev>
In-Reply-To: <473415.patch.785872b38ebd@nixpkgs.nixlore.dev>
References: <473415@nixpkgs.nixlore.dev> <473415.patch.785872b38ebd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473415#discussion_r2810365677
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mastodon-py/default.nix b/pkgs/development/python-modules/mastodon-py/default.nix
> @@ -42,7 +42,7 @@ buildPythonPackage rec {
>  
>    optional-dependencies = {
>      blurhash = [ blurhash ];
> -    grapheme = [ grapheme ];
> +    grapheme = [ graphemeu ];

Please revert: https://github.com/halcy/Mastodon.py/blob/v2.1.4/pyproject.toml#L41
