From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cffi: 1.17.1 -> 2.0.0
Date: Sun, 05 Oct 2025 21:08:37 +0000
Message-ID: <445749.rc2404668771@nixpkgs.nixlore.dev>
In-Reply-To: <445749.patch.3e4b64a501f4@nixpkgs.nixlore.dev>
References: <445749@nixpkgs.nixlore.dev> <445749.patch.3e4b64a501f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445749#discussion_r2404668771
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cffi/default.nix b/pkgs/development/python-modules/cffi/default.nix
> @@ -1,75 +1,46 @@
> [...]
> -    inherit version;
> -    pyproject = false;
> -
> -    # cffi is bundled with PyPy.
> -    dontUnpack = true;
> -
> -    # Some dependent packages expect to have pycparser available when using cffi.
> -    dependencies = [ pycparser ];

Frankly, this is a bug in these packages and shouldn't live rent-free in our cffi packaging.
