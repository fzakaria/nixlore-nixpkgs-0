From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] niri-taskbar: init at 0.4.0+niri.25.11
Date: Mon, 08 Dec 2025 18:17:17 +0000
Message-ID: <465614.r3553426629@nixpkgs.nixlore.dev>
In-Reply-To: <465614@nixpkgs.nixlore.dev>
References: <465614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465614#pullrequestreview-3553426629
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Tested on my own niri waybar config, works as expected. For future reference, it can be used like this (waybar configured via home-manager):
```nix
{
  modules-left = ["cffi/niri-taskbar" <...>];
  "cffi/niri-taskbar".module_path = "${pkgs.niri-taskbar}/lib/libniri_taskbar.so";
}
```
