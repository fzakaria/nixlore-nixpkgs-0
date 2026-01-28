From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.clipman: init at 3.3.3
Date: Wed, 28 Jan 2026 14:41:10 +0000
Message-ID: <484357.rc2736961755@nixpkgs.nixlore.dev>
In-Reply-To: <484357.patch.a57b91623200@nixpkgs.nixlore.dev>
References: <484357@nixpkgs.nixlore.dev> <484357.patch.a57b91623200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484357#discussion_r2736961755
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clipman/default.nix b/pkgs/development/python-modules/clipman/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  dbus-next,
> +  setuptools-scm,
> +}:
> +
> +buildPythonPackage {
> +  pname = "clipman";
> +  version = "3.3.3";
> +  src = fetchurl {

You should use [fetchFromGithub](https://nixos.org/manual/nixpkgs/stable/#fetchfromgithub) instead. Also your current expression doesn't build anything when using `nixpkgs-review`
