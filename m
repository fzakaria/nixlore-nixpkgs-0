From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] top-level/all-packages: remove overwriting by-name callPackage
Date: Mon, 20 Oct 2025 18:59:30 +0000
Message-ID: <453948.rc2445854151@nixpkgs.nixlore.dev>
In-Reply-To: <453948.patch.8017563e0860@nixpkgs.nixlore.dev>
References: <453948@nixpkgs.nixlore.dev> <453948.patch.8017563e0860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453948#discussion_r2445854151
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -11947,7 +11947,7 @@ self: super: with self; {
>  
>    plexwebsocket = callPackage ../development/python-modules/plexwebsocket { };
>  
> -  plfit = toPythonModule (pkgs.plfit.override { inherit (self) python; });
> +  plfit = toPythonModule (pkgs.plfit.override { withPython = self.python; });

Wrong commit?
