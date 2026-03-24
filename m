From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.qtile: enable (most) tests
Date: Tue, 24 Mar 2026 08:44:22 +0000
Message-ID: <502350.rc2979921781@nixpkgs.nixlore.dev>
In-Reply-To: <502350.patch.8a98cf6627f1@nixpkgs.nixlore.dev>
References: <502350@nixpkgs.nixlore.dev> <502350.patch.8a98cf6627f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502350#discussion_r2979921781
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qtile/default.nix b/pkgs/development/python-modules/qtile/default.nix
> @@ -8,6 +8,7 @@
>    cairo,
>    cffi,
>    glib,
> +  isort,

I'd put it near all the other `nativeCheckInputs`.
