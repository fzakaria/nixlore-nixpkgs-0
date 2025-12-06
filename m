From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnomeExtensions.forge: package manually
Date: Sat, 06 Dec 2025 14:42:32 +0000
Message-ID: <468438.rc2594970448@nixpkgs.nixlore.dev>
In-Reply-To: <468438.patch.1db54da55a20@nixpkgs.nixlore.dev>
References: <468438@nixpkgs.nixlore.dev> <468438.patch.1db54da55a20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468438#discussion_r2594970448
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/forge/default.nix b/pkgs/desktops/gnome/extensions/forge/default.nix

```suggestion
  meta = {
    description = "Tiling and window manager for GNOME";
    homepage = "https://extensions.gnome.org/extension/4481/forge/";
    license = lib.licenses.gpl2Plus;
    maintainers = with lib.maintainers; [ agustinmista ];
    platforms = lib.platforms.linux;
  };
```
