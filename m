From: "SUPERCILEX" <SUPERCILEX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ringboard: 0.12.2-unstable-2025-09-23 -> 0.13.2-unstable-2025-12-19
Date: Fri, 19 Dec 2025 22:18:20 +0000
Message-ID: <472514.rc2636457041@nixpkgs.nixlore.dev>
In-Reply-To: <472514.patch.4a71f4a1d96d@nixpkgs.nixlore.dev>
References: <472514@nixpkgs.nixlore.dev> <472514.patch.4a71f4a1d96d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472514#discussion_r2636457041
X-GitHub-Login: SUPERCILEX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/ringboard/package.nix b/pkgs/by-name/ri/ringboard/package.nix

This bash script was killed in favor of a built-in command in https://github.com/SUPERCILEX/clipboard-history/commit/9cdd9e1d33ce1126dc10fcef4982080bf9ed819b#diff-39d57ce928798393e3f7b4cca57fdd4fa2e99bfed8d07eba9d6caba02006db07

```suggestion
    sed -i "s|Exec=ringboard-egui|Exec=$(echo $(which ringboard-egui) toggle)|g" $out/share/applications/ringboard-egui.desktop
```
