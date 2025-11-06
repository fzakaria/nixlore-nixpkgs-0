From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.yamlloader: cleanup, disable broken test
Date: Thu, 06 Nov 2025 20:03:23 +0000
Message-ID: <459226.rc2500640826@nixpkgs.nixlore.dev>
In-Reply-To: <459226.rc2500528675@nixpkgs.nixlore.dev>
References: <459226@nixpkgs.nixlore.dev> <459226.rc2500528675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459226#discussion_r2500640826
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yamlloader/default.nix b/pkgs/development/python-modules/yamlloader/default.nix
> @@ -1,25 +1,24 @@
> [...]
> -
> -  src = fetchPypi {
> -    inherit pname version;
> -    hash = "sha256-wQrBMhpiaxyosJ0/Ov6YVbgYORxZmSp2tl5KLZXqxBs=";
> +  src = fetchFromGitHub {
> +    owner = "Phynix";
> +    repo = "yamlloader";
> +    rev = version;

Fixed.
