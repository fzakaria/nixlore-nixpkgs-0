From: "donn" <donn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libparse-python: init at 0-unstable-2025-12-15
Date: Sat, 20 Dec 2025 21:42:27 +0000
Message-ID: <471693.rc2637385388@nixpkgs.nixlore.dev>
In-Reply-To: <471693.rc2637382846@nixpkgs.nixlore.dev>
References: <471693@nixpkgs.nixlore.dev> <471693.rc2637382846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471693#discussion_r2637385388
X-GitHub-Login: donn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libparse-python/package.nix b/pkgs/development/python-modules/libparse-python/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +buildPythonPackage {
> +  pname = "libparse-python";
> +  version = "0-unstable-2025-08-30";
> +
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {

(i.e. i already handle building the source distribution necessary for this and you don't need a recursive git clone of yosys for every build)
