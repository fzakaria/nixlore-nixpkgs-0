From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Datalad next unbreak
Date: Sun, 29 Nov 2026 18:55:09 +0000
Message-ID: <592601.rc4732703789@nixpkgs.nixlore.dev>
In-Reply-To: <592601.patch.fafa7ae2ef95@nixpkgs.nixlore.dev>
References: <592601@nixpkgs.nixlore.dev> <592601.patch.fafa7ae2ef95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592601#discussion_r4732703789
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datalad-next/default.nix b/pkgs/development/python-modules/datalad-next/default.nix
> @@ -124,8 +141,5 @@ buildPythonPackage {
>      homepage = "https://github.com/datalad/datalad-next";
>      license = lib.licenses.mit;
>      maintainers = with lib.maintainers; [ gador ];
> -    # fails with 'flaky' not found in `markers` configuration option

Thank you!
