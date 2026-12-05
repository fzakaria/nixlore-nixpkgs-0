From: "simon-andrews" <simon-andrews@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.harlequin-snowflake: init at 0.1.0, harlequin: add snowflake adapter
Date: Sat, 05 Dec 2026 16:23:15 +0000
Message-ID: <596192.rc4811986678@nixpkgs.nixlore.dev>
In-Reply-To: <596192.rc4776997595@nixpkgs.nixlore.dev>
References: <596192@nixpkgs.nixlore.dev> <596192.rc4776997595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596192#discussion_r4811986678
X-GitHub-Login: simon-andrews
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/harlequin-snowflake/default.nix b/pkgs/development/python-modules/harlequin-snowflake/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +}:
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "harlequin-snowflake";
> +  version = "0.1.0";
> +  pyproject = true;
> +
> +  src = fetchPypi {

I've switched it to GitHub.
