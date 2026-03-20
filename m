From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixedit: init at 0.1.0
Date: Fri, 20 Mar 2026 21:33:50 +0000
Message-ID: <501736.rc2968078222@nixpkgs.nixlore.dev>
In-Reply-To: <501736.patch.fc561f5ef8dc@nixpkgs.nixlore.dev>
References: <501736@nixpkgs.nixlore.dev> <501736.patch.fc561f5ef8dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501736#discussion_r2968078222
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixedit/package.nix b/pkgs/by-name/ni/nixedit/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +      nixedit is a terminal-based user interface for searching, installing,
> +      and removing NixOS packages by directly editing your Nix configuration files.
> +      It provides an intuitive way to manage your system packages without
> +      manually editing configuration files.
> +    '';
> +    homepage = "https://github.com/roamingparrot/nixos-config-manager";
> +    license = licenses.mit;
> +    maintainers = [ ];

Please add yourself to the maintainer list, otherwise people will not have a point of contact for reporting issues about this package
