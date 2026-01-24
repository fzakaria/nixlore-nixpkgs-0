From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.csvw: 1.11.0 -> 3.7.0
Date: Sat, 24 Jan 2026 00:00:46 +0000
Message-ID: <482851.rc2723222010@nixpkgs.nixlore.dev>
In-Reply-To: <482851.patch.93d1d04afc92@nixpkgs.nixlore.dev>
References: <482851@nixpkgs.nixlore.dev> <482851.patch.93d1d04afc92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482851#discussion_r2723222010
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/csvw/default.nix b/pkgs/development/python-modules/csvw/default.nix
> @@ -3,49 +3,75 @@
> [...]
>      "test_write_file_exists"
> -    # https://github.com/cldf/csvw/issues/58
> -    "test_roundtrip_escapechar"
> -    "test_escapequote_escapecharquotechar_final"
> -    "test_doubleQuote"
> +  ];
> +
> +  disabledTestPaths = [

Can you add a comment explaining why theese paths are disabled
