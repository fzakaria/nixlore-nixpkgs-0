From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/52] Mate toplevel
Date: Mon, 09 Feb 2026 15:11:50 +0000
Message-ID: <488488.c3872307399@nixpkgs.nixlore.dev>
In-Reply-To: <488488@nixpkgs.nixlore.dev>
References: <488488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488488#issuecomment-3872307399
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:-)
```
nixos/modules/services/x11/desktop-managers/mate.nix:32:        example = literalExpression "with pkgs.mate; [ mate-applets ]";
nixos/modules/services/x11/desktop-managers/mate.nix:39:        example = lib.literalExpression "with pkgs.mate; [ caja-extensions ]";
nixos/tests/mate.nix:61:          machine.succeed("xargs --null --max-args=1 echo < /proc/$(pgrep -xf mate-panel)/environ | grep 'MATE_PANEL_APPLETS_DIR' | grep '${pkgs.mate.mate-panel-with-applets.pname}'")
```
