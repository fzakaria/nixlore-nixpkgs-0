From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Datalad next unbreak
Date: Mon, 30 Nov 2026 09:53:25 +0000
Message-ID: <592601.rc4737426509@nixpkgs.nixlore.dev>
In-Reply-To: <592601.rc4732703789@nixpkgs.nixlore.dev>
References: <592601@nixpkgs.nixlore.dev> <592601.rc4732703789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592601#discussion_r4737426509
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datalad-next/default.nix b/pkgs/development/python-modules/datalad-next/default.nix
> @@ -124,8 +141,5 @@ buildPythonPackage {
>      homepage = "https://github.com/datalad/datalad-next";
>      license = lib.licenses.mit;
>      maintainers = with lib.maintainers; [ gador ];
> -    # fails with 'flaky' not found in `markers` configuration option

Thanks for the review!
