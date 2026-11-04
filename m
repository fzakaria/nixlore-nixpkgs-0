From: "nimakalantar" <nimakalantar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fair-async-rlock: init at 1.0.7
Date: Wed, 04 Nov 2026 15:49:50 +0000
Message-ID: <582904.rc4469792091@nixpkgs.nixlore.dev>
In-Reply-To: <582904.rc4468513203@nixpkgs.nixlore.dev>
References: <582904@nixpkgs.nixlore.dev> <582904.rc4468513203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582904#discussion_r4469792091
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fair-async-rlock/default.nix b/pkgs/development/python-modules/fair-async-rlock/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +}:
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "fair-async-rlock";
> +  version = "1.0.7";
> +  pyproject = true;
> +
> +  src = fetchPypi {

Now fetches the upstream repository. Upstream has no tags, so it is pinned to the commit that reports 1.0.7.
