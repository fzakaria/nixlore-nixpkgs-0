From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "python3Packages.systemd-python: switch to systemdLibs"
Date: Wed, 29 Jul 2026 12:14:28 +0000
Message-ID: <546971.rc3674081931@nixpkgs.nixlore.dev>
In-Reply-To: <546971.patch.7a33dd082ee4@nixpkgs.nixlore.dev>
References: <546971@nixpkgs.nixlore.dev> <546971.patch.7a33dd082ee4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546971#discussion_r3674081931
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/systemd-python/default.nix b/pkgs/development/python-modules/systemd-python/default.nix
> @@ -26,7 +26,7 @@ buildPythonPackage rec {
>  
>    nativeBuildInputs = [ pkg-config ];
>  
> -  buildInputs = [ systemdLibs ];
> +  buildInputs = [ systemd ];

Please add a short comment here, so that the next person does not try systemdLibs again.
