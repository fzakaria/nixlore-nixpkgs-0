From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update patchance 1.1.0 to 1.4.0
Date: Fri, 19 Jun 2026 00:40:59 +0000
Message-ID: <533120.rc3439659767@nixpkgs.nixlore.dev>
In-Reply-To: <533120.rc3439476980@nixpkgs.nixlore.dev>
References: <533120@nixpkgs.nixlore.dev> <533120.rc3439476980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533120#discussion_r3439659767
X-GitHub-Login: unclechu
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

Done
