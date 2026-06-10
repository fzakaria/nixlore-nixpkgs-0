From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.bittensor: init at 10.5.0
Date: Wed, 10 Jun 2026 16:41:47 +0000
Message-ID: <517497.rc3389963190@nixpkgs.nixlore.dev>
In-Reply-To: <517497.rc3384994604@nixpkgs.nixlore.dev>
References: <517497@nixpkgs.nixlore.dev> <517497.rc3384994604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517497#discussion_r3389963190
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/msgpack-numpy-opentensor/default.nix b/pkgs/development/python-modules/msgpack-numpy-opentensor/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +buildPythonPackage (finalAttrs: {
> +  pname = "msgpack-numpy-opentensor";
> +  version = "0.5.0";
> +  format = "setuptools";
> +
> +  __structuredAttrs = true;
> +
> +  src = fetchPypi {

Their GitHub doesn't tag the PyPi release (instead it tags an older commit as 1.0??), so I used PyPi

Upstreams issues are closed so sadly I can't open an issue on their end, but I added a comment here to explain
