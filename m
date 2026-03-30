From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixedit: init at 0.1.0
Date: Mon, 30 Mar 2026 18:08:48 +0000
Message-ID: <501736.rc3011403057@nixpkgs.nixlore.dev>
In-Reply-To: <501736.patch.fc561f5ef8dc@nixpkgs.nixlore.dev>
References: <501736@nixpkgs.nixlore.dev> <501736.patch.fc561f5ef8dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501736#discussion_r3011403057
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixedit/package.nix b/pkgs/by-name/ni/nixedit/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    description = "TUI for managing NixOS packages";
> +    longDescription = ''
> +      nixedit is a terminal-based user interface for searching, installing,
> +      and removing NixOS packages by directly editing your Nix configuration files.
> +      It provides an intuitive way to manage your system packages without
> +      manually editing configuration files.
> +    '';
> +    homepage = "https://github.com/roamingparrot/nixos-config-manager";

```suggestion
    homepage = "https://github.com/roamingparrot/nixedit";
```
