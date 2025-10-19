From: "monk3yd" <monk3yd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.impit: init at 0.7.1
Date: Sun, 19 Oct 2025 17:06:35 +0000
Message-ID: <451542.rc2443400698@nixpkgs.nixlore.dev>
In-Reply-To: <451542.rc2426755908@nixpkgs.nixlore.dev>
References: <451542@nixpkgs.nixlore.dev> <451542.rc2426755908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451542#discussion_r2443400698
X-GitHub-Login: monk3yd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/impit/default.nix b/pkgs/development/python-modules/impit/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  rustc,
> +  perl,
> +}:
> +buildPythonPackage rec {
> +  pname = "impit";
> +  version = "0.7.1";
> +  format = "pyproject";
> +  src = fetchPypi {

Think its done! Thanks for all your feedback and references!
