From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pandoralauncher: init at 2.7.3
Date: Sun, 01 Feb 2026 09:59:32 +0000
Message-ID: <479811.rc2750945515@nixpkgs.nixlore.dev>
In-Reply-To: <479811.patch.2ad0526c76ba@nixpkgs.nixlore.dev>
References: <479811@nixpkgs.nixlore.dev> <479811.patch.2ad0526c76ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479811#discussion_r2750945515
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pandoralauncher-unwrapped/package.nix b/pkgs/by-name/pa/pandoralauncher-unwrapped/package.nix

You could use a for loop to make this a bit cleaner.
```sh
    for size in 16 32 48 256; do
      install -Dm444 package/windows_icons/icon_"$size"x"$size".png $out/share/icons/hicolor/"$size"x"$size"/apps/pandora-launcher.png
    done
```
