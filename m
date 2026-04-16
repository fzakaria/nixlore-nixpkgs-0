From: "cronyakatsuki" <cronyakatsuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: where-is-my-sddm-theme
Date: Thu, 16 Apr 2026 12:54:45 +0000
Message-ID: <510489.c4260207755@nixpkgs.nixlore.dev>
In-Reply-To: <510489@nixpkgs.nixlore.dev>
References: <510489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510489#issuecomment-4260207755
X-GitHub-Login: cronyakatsuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the config I have for the theme, guess something in it makes it fail to build:

```nix
      (pkgs.where-is-my-sddm-theme.override {
        variants = ["qt6" "qt5"];
        themeConfig.General = {
          showSessionsByDefault = true;

          background = "${pkgs.nixos-icons}/share/icons/hicolor/scalable/apps/nix-snowflake.svg";
          backgroundFill = "#282828";
          backgroundMode = "none";
        };
      })
```
