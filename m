From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] devpi-web: init at 5.0.1
Date: Mon, 09 Mar 2026 19:35:19 +0000
Message-ID: <495637.rc2907526203@nixpkgs.nixlore.dev>
In-Reply-To: <495637.rc2907203336@nixpkgs.nixlore.dev>
References: <495637@nixpkgs.nixlore.dev> <495637.rc2907203336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495637#discussion_r2907526203
X-GitHub-Login: makefu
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

@sarahec created an envelope [‎`pkgs/by-name/de/devpi-server/package.nix`‎](https://github.com/NixOS/nixpkgs/pull/494912/changes#diff-dceae809c960b8b337eb3db85eb4edf27fed2d57d62cbaf328f3505b4179e334) which allows to expose the package via pkgs/by-name so no extra entry in top-level is required. but as i wrote in the other PR as well, i am fine with what you did!
