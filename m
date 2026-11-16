From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.aioquic_1_2: move to proper package; mitmproxy: use aioquic_1_2 properly
Date: Mon, 16 Nov 2026 12:37:33 +0000
Message-ID: <588368.rc4585797528@nixpkgs.nixlore.dev>
In-Reply-To: <588368.rc4580711277@nixpkgs.nixlore.dev>
References: <588368@nixpkgs.nixlore.dev> <588368.rc4580711277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588368#discussion_r4585797528
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioquic_1_2/default.nix b/pkgs/development/python-modules/aioquic_1_2/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "aioquic";
> +  version = "1.2.0";
> +  pyproject = true;
> +
> +  src = fetchPypi {

I just copied that from aioquic package because overrideAttrs is not allowed. Having to fix everything that is in that package is a bit annoying ....
