From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prefect: 3.4.5 -> 3.4.24; python3Packages.prefect: init at 3.4.24
Date: Mon, 27 Apr 2026 15:47:04 +0000
Message-ID: <449048.rc3148532311@nixpkgs.nixlore.dev>
In-Reply-To: <449048.patch.55dc9cfe7e78@nixpkgs.nixlore.dev>
References: <449048@nixpkgs.nixlore.dev> <449048.patch.55dc9cfe7e78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449048#discussion_r3148532311
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -12144,6 +12144,8 @@ self: super: with self; {
>  
>    precisely = callPackage ../development/python-modules/precisely { };
>  
> +  prefect = toPythonModule pkgs.prefect;

Why was this nonsense merged?
This way `python314Packages.prefect` is still using Python 3.13.
