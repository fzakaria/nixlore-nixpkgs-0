From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] devpi-web: init at 5.0.1
Date: Tue, 10 Mar 2026 03:38:51 +0000
Message-ID: <495637.rc2909132961@nixpkgs.nixlore.dev>
In-Reply-To: <495637.rc2907203336@nixpkgs.nixlore.dev>
References: <495637@nixpkgs.nixlore.dev> <495637.rc2907203336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495637#discussion_r2909132961
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3872,7 +3870,9 @@ self: super: with self; {
>  
>    devpi-ldap = callPackage ../development/python-modules/devpi-ldap { };
>  
> -  devpi-server = callPackage ../development/python-modules/devpi-server { };
> +  devpi-server = callPackage ../by-name/de/devpi-server/unwrapped.nix { };

@makefu FYI I unwrapped `devpi-server` as it was not being found as a dependency when used in the wrapped application form.
