From: "sirdharma" <sirdharma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/steam: cursor theme is not passed through to steam
Date: Thu, 16 Oct 2025 15:33:18 +0000
Message-ID: <437281.c3411478276@nixpkgs.nixlore.dev>
In-Reply-To: <437281@nixpkgs.nixlore.dev>
References: <437281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437281#issuecomment-3411478276
X-GitHub-Login: sirdharma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Check my reply from the linked thread above here: https://reddit.com/r/NixOS/comments/1htxgly/steam_not_using_cursor_theme/m5ixid3/?context=3#m5ixid3
> 
> I don't do this anymore, but it should still work. [This is what I do now](https://github.com/keenanweaver/nix-config/blob/466185d87e9daf08c1627631b1eeeab4a743ef9b/modules/desktop-environments/theming/default.nix#L247). I haven't had any weird cursor issues anywhere in NixOS since doing this.

Thanks @keenanweaver 🙏  Unfortunately, setting the following did not solve the issue:

```
programs.steam = {
    package = pkgs.steam.override {
      extraPkgs =
        pkgs: with pkgs; [
          adwaita-icon-theme
        ];
    };
  };
```
