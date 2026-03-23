From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixedit: init at 0.1.0
Date: Mon, 23 Mar 2026 07:05:42 +0000
Message-ID: <501736.rc2973243329@nixpkgs.nixlore.dev>
In-Reply-To: <501736.patch.fc561f5ef8dc@nixpkgs.nixlore.dev>
References: <501736@nixpkgs.nixlore.dev> <501736.patch.fc561f5ef8dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501736#discussion_r2973243329
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixedit/package.nix b/pkgs/by-name/ni/nixedit/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +      It provides an intuitive way to manage your system packages without
> +      manually editing configuration files.
> +    '';
> +    homepage = "https://github.com/roamingparrot/nixos-config-manager";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ roamingparrot ];
> +    mainProgram = "nixedit";
> +    platforms = lib.platforms.linux;

Probably should be `platforms = lib.platforms.all;` instead.
