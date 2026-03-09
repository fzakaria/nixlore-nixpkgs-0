From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] devpi-web: init at 5.0.1
Date: Mon, 09 Mar 2026 18:31:11 +0000
Message-ID: <495637.rc2907219958@nixpkgs.nixlore.dev>
In-Reply-To: <495637.rc2907203336@nixpkgs.nixlore.dev>
References: <495637@nixpkgs.nixlore.dev> <495637.rc2907203336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495637#discussion_r2907219958
X-GitHub-Login: con-f-use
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

not sure what you mean, because your link doesn't link to a comment or specific line, but sarah did look this pr over and this time this is actually a python package.
