From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] treewide: fix many missing srcs in python3Packages
Date: Mon, 15 Dec 2025 22:52:05 +0000
Message-ID: <470777.rc2621115214@nixpkgs.nixlore.dev>
In-Reply-To: <470777.rc2620803360@nixpkgs.nixlore.dev>
References: <470777@nixpkgs.nixlore.dev> <470777.rc2620803360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470777#discussion_r2621115214
X-GitHub-Login: DieracDelta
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

I think the only other option here besides upgrading is to point at the github, but it fails tests (not sure why..)
