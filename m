From: "hamidr" <hamidr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ladybugdb, python3Packages.real-ladybug: init at 0.14.1
Date: Thu, 29 Jan 2026 12:38:22 +0000
Message-ID: <484447.rc2741442032@nixpkgs.nixlore.dev>
In-Reply-To: <484447.rc2737281594@nixpkgs.nixlore.dev>
References: <484447@nixpkgs.nixlore.dev> <484447.rc2737281594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484447#discussion_r2741442032
X-GitHub-Login: hamidr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/real-ladybug/default.nix b/pkgs/development/python-modules/real-ladybug/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  cmake,
> +}:
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "real-ladybug";
> +  version = "0.14.1";
> +
> +  src = fetchPypi {

i think it's best to keep the reference to pypi.org. It's a python module after all. if at some point the author decided to move away from Github, I'd rather have the reference link of a python module instead of github's.
