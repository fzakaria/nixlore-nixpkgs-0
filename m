From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qrcodegen: init at 1.8.0
Date: Tue, 12 Aug 2025 07:50:49 +0000
Message-ID: <432987.rc2269005570@nixpkgs.nixlore.dev>
In-Reply-To: <432987.rc2268536706@nixpkgs.nixlore.dev>
References: <432987@nixpkgs.nixlore.dev> <432987.rc2268536706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432987#discussion_r2269005570
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qrcodegen/default.nix b/pkgs/development/python-modules/qrcodegen/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "qrcodegen";
> +  pyproject = true;
> +
> +  inherit (qrcodegen)
> +    version
> +    src
> +    meta

I'm curious, is this suggestion a style choice or are there other considerations?
