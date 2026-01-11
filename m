From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.smolagents: 1.21.3 -> 1.23.0; fix python3.14 build
Date: Sun, 11 Jan 2026 09:11:53 +0000
Message-ID: <477978.rc2679368556@nixpkgs.nixlore.dev>
In-Reply-To: <477978.patch.373b6caf7cf3@nixpkgs.nixlore.dev>
References: <477978@nixpkgs.nixlore.dev> <477978.patch.373b6caf7cf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477978#discussion_r2679368556
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/smolagents/default.nix b/pkgs/development/python-modules/smolagents/default.nix
> @@ -126,6 +127,7 @@ buildPythonPackage (finalAttrs: {
>    nativeCheckInputs = [
>      ipython
>      pytest-datadir
> +    pytest-timeout

Is `pytest-timeout` really required? Or was it just for you to debug?
