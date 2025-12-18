From: "dmkhitaryan" <dmkhitaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flameshot: No GSettings schemas are installed on the system
Date: Thu, 18 Dec 2025 08:08:07 +0000
Message-ID: <471817.c3668939232@nixpkgs.nixlore.dev>
In-Reply-To: <471817@nixpkgs.nixlore.dev>
References: <471817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471817#issuecomment-3668939232
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there! I don't seem to be able to replicate the issue you experience, unfortunately; screenshots are saved properly as seen in log below.

```Nix
[nix-shell:~]$ flameshot
QLayout: Attempting to add QLayout "" to SidePanelWidget "", which already has a layout
QPainter::begin: Paint device returned engine == 0, type: 2
QPainter::setRenderHint: Painter must be active to set rendering hints
QPainter::setCompositionMode: Painter not active
QPainter::translate: Painter not active
QPainter::setPen: Painter not active
QPainter::setBrush: Painter not active
QPainter::drawEllipse: Painter not active
QPainter::setBrush: Painter not active
QPainter::drawEllipse: Painter not active
flameshot: info: Capture saved as /home/kibter/Pictures/2025-12-18_11-26.png
```
For reference, my nix-info (edit: I also use GNOME 49):
```Nix
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.0, NixOS, 26.05 (Yarara), 26.05pre910362.2fbfb1d73d23`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0
 - nixpkgs: `/nix/store/1hkypiv924xh64jw1bmfm0s8s4v0s0ax-source`
```
I will say: you noted at the top that you're on unstable branch (26.05), but your system info suggests you're actually on 25.11? I assume you want to be on unstable, so could you double-check that, please?
