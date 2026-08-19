From: "Granddave" <Granddave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keeper-gui: init at 18.6.6
Date: Wed, 19 Aug 2026 16:37:25 +0000
Message-ID: <554345.rc3814911545@nixpkgs.nixlore.dev>
In-Reply-To: <554345.patch.1ef11574c439@nixpkgs.nixlore.dev>
References: <554345@nixpkgs.nixlore.dev> <554345.patch.1ef11574c439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554345#discussion_r3814911545
X-GitHub-Login: Granddave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keeper-gui/package.nix b/pkgs/by-name/ke/keeper-gui/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +  pcsclite,
> +  libgbm,
> +  libnotify,
> +  libdrm,
> +  gvfs,
> +}:
> +let
> +  pname = "keeperpasswordmanager";

I think this should match the package directory, i.e. `keeper-gui`?
