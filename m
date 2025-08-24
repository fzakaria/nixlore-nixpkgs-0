From: "ktechmidas" <ktechmidas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nmgui: init at 1.0.0
Date: Sun, 24 Aug 2025 07:20:13 +0000
Message-ID: <436160.rc2296544113@nixpkgs.nixlore.dev>
In-Reply-To: <436160.rc2296370672@nixpkgs.nixlore.dev>
References: <436160@nixpkgs.nixlore.dev> <436160.rc2296370672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436160#discussion_r2296544113
X-GitHub-Login: ktechmidas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nm/nmgui/package.nix b/pkgs/by-name/nm/nmgui/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +  glib,
> +  networkmanager,
> +  makeDesktopItem,
> +}:
> +
> +let
> +  python = python3.override {
> +    packageOverrides = self: super: {

The approach isn't entirely new, ie. octoprint does it: https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/oc/octoprint/package.nix but usually packages are more complicated
