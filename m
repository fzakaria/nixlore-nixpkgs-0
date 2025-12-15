From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] treewide: fix many missing srcs in python3Packages
Date: Mon, 15 Dec 2025 20:48:40 +0000
Message-ID: <470777.rc2620803360@nixpkgs.nixlore.dev>
In-Reply-To: <470777.patch.a766c330c61a@nixpkgs.nixlore.dev>
References: <470777@nixpkgs.nixlore.dev> <470777.patch.a766c330c61a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470777#discussion_r2620803360
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/insteon-frontend-home-assistant/default.nix b/pkgs/development/python-modules/insteon-frontend-home-assistant/default.nix
> @@ -14,8 +14,9 @@ buildPythonPackage rec {
>    disabled = pythonOlder "3.10";
>  
>    src = fetchPypi {
> -    inherit pname version;
> -    hash = "sha256-NZwnx8tlXnsVCk4nvNjOg3cjSr2CnjqWcZG7xFTC2wA=";
> +    inherit pname;
> +    version = "0.5.0.post1";

That will break on updates, please change version if possible.
