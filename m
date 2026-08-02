From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catgirldownloader: init at 0.5
Date: Sun, 02 Aug 2026 12:16:55 +0000
Message-ID: <548341.rc3698974239@nixpkgs.nixlore.dev>
In-Reply-To: <548341.patch.6cd3e717ef73@nixpkgs.nixlore.dev>
References: <548341@nixpkgs.nixlore.dev> <548341.patch.6cd3e717ef73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548341#discussion_r3698974239
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catgirldownloader/package.nix b/pkgs/by-name/ca/catgirldownloader/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  wrapGAppsHook4,
> +  meson,
> +  ninja,
> +  pkg-config,
> +  gettext,
> +  desktop-file-utils,
> +}:
> +python3.pkgs.buildPythonApplication rec {

nit: `finalAttrs` would be perferable to `rec`
