From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] hypr*: Enable separateDebugInfo
Date: Thu, 02 Jul 2026 17:29:02 +0000
Message-ID: <537866.r4619818339@nixpkgs.nixlore.dev>
In-Reply-To: <537866@nixpkgs.nixlore.dev>
References: <537866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537866#pullrequestreview-4619818339
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could also add  `separateDebugInfo` for the other components if we're going to support it everywhere. 

-  **xdg-desktop-portal-hyprland** (`pkgs/applications/window-managers/hyprwm/xdg-desktop-portal-hyprland/default.nix`):
    - Add `separateDebugInfo = !debug;`.
-  **hypridle** (`pkgs/by-name/hy/hypridle/package.nix`):
    - Add `cmakeBuildType = "RelWithDebInfo";` and `separateDebugInfo = true;`.
-  **hyprpaper** (`pkgs/by-name/hy/hyprpaper/package.nix`):
   - Add `cmakeBuildType = "RelWithDebInfo";` and `separateDebugInfo = true;`.
-  **hyprsunset** (`pkgs/by-name/hy/hyprsunset/package.nix`):
   - Add `cmakeBuildType = "RelWithDebInfo";` and `separateDebugInfo = true;`.
-  **hyprpicker** (`pkgs/by-name/hy/hyprpicker/package.nix`):
    - Update `cmakeBuildType` to `"RelWithDebInfo"` (when `!debug`) and add `separateDebugInfo = !debug;`.
