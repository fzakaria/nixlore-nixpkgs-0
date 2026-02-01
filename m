From: "Lomig" <Lomig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: owncloud-client: crashes with error module "kvantum" is not installed
Date: Sun, 01 Feb 2026 17:43:51 +0000
Message-ID: <485088.c3831550529@nixpkgs.nixlore.dev>
In-Reply-To: <485088@nixpkgs.nixlore.dev>
References: <485088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485088#issuecomment-3831550529
X-GitHub-Login: Lomig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue, on the last Stable version of NixOS (`25.11` ) using `Hyprland`.

* Using a nix shell adding `libsForQt5.qtstyleplugin-kvantum` fails with the same error.
* If I `unset` the variable `$QT_STYLE_OVERRIDE` and then `export QT_QPA_PLATFORM=wayland`, it works though.


It it helps.
