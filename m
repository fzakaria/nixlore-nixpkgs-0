From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update patchance 1.1.0 to 1.4.0
Date: Thu, 18 Jun 2026 23:36:11 +0000
Message-ID: <533120.rc3439476980@nixpkgs.nixlore.dev>
In-Reply-To: <533120.patch.78cde7e5e28f@nixpkgs.nixlore.dev>
References: <533120@nixpkgs.nixlore.dev> <533120.patch.78cde7e5e28f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533120#discussion_r3439476980
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jack-client/default.nix b/pkgs/development/python-modules/jack-client/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  setuptools,
> +  cffi,
> +  numpy,
> +  libjack2,
> +}:
> +
> +# https://pypi.org/project/JACK-Client/
> +buildPythonPackage rec {

Please use finalAttrs instead of rec
