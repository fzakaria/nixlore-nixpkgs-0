From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uncompyle6: 3.9.2 -> 3.9.3
Date: Mon, 29 Sep 2025 17:20:16 +0000
Message-ID: <447237.rc2388687914@nixpkgs.nixlore.dev>
In-Reply-To: <447237.rc2388658802@nixpkgs.nixlore.dev>
References: <447237@nixpkgs.nixlore.dev> <447237.rc2388658802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447237#discussion_r2388687914
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uncompyle6/default.nix b/pkgs/development/python-modules/uncompyle6/default.nix
> @@ -39,6 +40,8 @@ buildPythonPackage rec {
>    # as the project only targets bytecode of versions <= 3.8
>    doCheck = false;
> 
> +  passthru.updateScript = nix-update-script { };

Oops, got it
