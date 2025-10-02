From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtorrent-rasterbar: fix pkgconfig file
Date: Thu, 02 Oct 2025 22:31:23 +0000
Message-ID: <447945.c3363446069@nixpkgs.nixlore.dev>
In-Reply-To: <447945@nixpkgs.nixlore.dev>
References: <447945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447945#issuecomment-3363446069
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 447945`
Commit: `93c3b6f10bd64923fe0523c36e6840ad04f4bb8d`

---
### `x86_64-linux`

  :white_check_mark: 18 packages built:

- btfs
- deluge (deluge-2_x, deluge-gtk)
- deluge.dist (deluge-2_x.dist)
- deluged
- deluged.dist
- flexget
- flexget.dist
- libtorrent-rasterbar (libtorrent-rasterbar-2_0_x)
- libtorrent-rasterbar.dev (libtorrent-rasterbar-2_0_x.dev)
- libtorrent-rasterbar.python (libtorrent-rasterbar-2_0_x.python, python313Packages.libtorrent-rasterbar, python313Packages.libtorrent-rasterbar.dev, python313Packages.libtorrent-rasterbar.python)
- python312Packages.libtorrent-rasterbar (python312Packages.libtorrent-rasterbar.dev, python312Packages.libtorrent-rasterbar.python)
- qbittorrent
- qbittorrent-enhanced
- qbittorrent-enhanced-nox
- qbittorrent-nox
- tribler
- tribler.dist
- vlc-bittorrent

---
### `aarch64-linux`

  :white_check_mark: 18 packages built:

- btfs
- deluge (deluge-2_x, deluge-gtk)
- deluge.dist (deluge-2_x.dist)
- deluged
- deluged.dist
- flexget
- flexget.dist
- libtorrent-rasterbar (libtorrent-rasterbar-2_0_x)
- libtorrent-rasterbar.dev (libtorrent-rasterbar-2_0_x.dev)
- libtorrent-rasterbar.python (libtorrent-rasterbar-2_0_x.python, python313Packages.libtorrent-rasterbar, python313Packages.libtorrent-rasterbar.dev, python313Packages.libtorrent-rasterbar.python)
- python312Packages.libtorrent-rasterbar (python312Packages.libtorrent-rasterbar.dev, python312Packages.libtorrent-rasterbar.python)
- qbittorrent
- qbittorrent-enhanced
- qbittorrent-enhanced-nox
- qbittorrent-nox
- tribler
- tribler.dist
- vlc-bittorrent

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- deluged
- deluged.dist

  :white_check_mark: 12 packages built:

- deluge (deluge-2_x, deluge-gtk)
- deluge.dist (deluge-2_x.dist)
- flexget
- flexget.dist
- libtorrent-rasterbar (libtorrent-rasterbar-2_0_x)
- libtorrent-rasterbar.dev (libtorrent-rasterbar-2_0_x.dev)
- libtorrent-rasterbar.python (libtorrent-rasterbar-2_0_x.python, python313Packages.libtorrent-rasterbar, python313Packages.libtorrent-rasterbar.dev, python313Packages.libtorrent-rasterbar.python)
- python312Packages.libtorrent-rasterbar (python312Packages.libtorrent-rasterbar.dev, python312Packages.libtorrent-rasterbar.python)
- qbittorrent
- qbittorrent-enhanced
- qbittorrent-enhanced-nox
- qbittorrent-nox

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- deluged
- deluged.dist

  :white_check_mark: 12 packages built:

- deluge (deluge-2_x, deluge-gtk)
- deluge.dist (deluge-2_x.dist)
- flexget
- flexget.dist
- libtorrent-rasterbar (libtorrent-rasterbar-2_0_x)
- libtorrent-rasterbar.dev (libtorrent-rasterbar-2_0_x.dev)
- libtorrent-rasterbar.python (libtorrent-rasterbar-2_0_x.python, python313Packages.libtorrent-rasterbar, python313Packages.libtorrent-rasterbar.dev, python313Packages.libtorrent-rasterbar.python)
- python312Packages.libtorrent-rasterbar (python312Packages.libtorrent-rasterbar.dev, python312Packages.libtorrent-rasterbar.python)
- qbittorrent
- qbittorrent-enhanced
- qbittorrent-enhanced-nox
- qbittorrent-nox

---

Error logs: `x86_64-darwin`

deluged
<pre>adding &#x27;deluge/ui/web/themes/images/gray/window/left-corners.png&#x27;
adding &#x27;deluge/ui/web/themes/images/gray/window/left-right.png&#x27;
adding &#x27;deluge/ui/web/themes/images/gray/window/right-corners.png&#x27;
adding &#x27;deluge/ui/web/themes/images/gray/window/top-bottom.png&#x27;
adding &#x27;deluge-2.2.0.dist-info/licenses/AUTHORS&#x27;
adding &#x27;deluge-2.2.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;deluge-2.2.0.dist-info/METADATA&#x27;
adding &#x27;deluge-2.2.0.dist-info/WHEEL&#x27;
adding &#x27;deluge-2.2.0.dist-info/entry_points.txt&#x27;
adding &#x27;deluge-2.2.0.dist-info/top_level.txt&#x27;
adding &#x27;deluge-2.2.0.dist-info/RECORD&#x27;
removing build/bdist.macosx-11.3-x86_64/wheel
Finished executing setuptoolsBuildPhase
Running phase: glibPreInstallPhase
Running phase: glibPreInstallPhase
Running phase: installPhase
Executing pypaInstallPhase
Successfully installed deluge-2.2.0-py3-none-any.whl
rm: cannot remove &#x27;/nix/store/w6rwhca3mz5lzf5arpaqacf8mms48f9j-python3.13-deluged-2.2.0/share/icons&#x27;: No such file or directory
rm: cannot remove &#x27;/nix/store/w6rwhca3mz5lzf5arpaqacf8mms48f9j-python3.13-deluged-2.2.0/share/pixmaps&#x27;: No such file or directory</pre>

---

Error logs: `aarch64-darwin`

deluged
<pre>adding &#x27;deluge/ui/web/themes/images/gray/window/left-corners.png&#x27;
adding &#x27;deluge/ui/web/themes/images/gray/window/left-right.png&#x27;
adding &#x27;deluge/ui/web/themes/images/gray/window/right-corners.png&#x27;
adding &#x27;deluge/ui/web/themes/images/gray/window/top-bottom.png&#x27;
adding &#x27;deluge-2.2.0.dist-info/licenses/AUTHORS&#x27;
adding &#x27;deluge-2.2.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;deluge-2.2.0.dist-info/METADATA&#x27;
adding &#x27;deluge-2.2.0.dist-info/WHEEL&#x27;
adding &#x27;deluge-2.2.0.dist-info/entry_points.txt&#x27;
adding &#x27;deluge-2.2.0.dist-info/top_level.txt&#x27;
adding &#x27;deluge-2.2.0.dist-info/RECORD&#x27;
removing build/bdist.macosx-11.3-arm64/wheel
Finished executing setuptoolsBuildPhase
Running phase: glibPreInstallPhase
Running phase: glibPreInstallPhase
Running phase: installPhase
Executing pypaInstallPhase
Successfully installed deluge-2.2.0-py3-none-any.whl
rm: cannot remove &#x27;/nix/store/irwi4fr4cbwpivgvp7f7h5ql3z75ndx7-python3.13-deluged-2.2.0/share/icons&#x27;: No such file or directory
rm: cannot remove &#x27;/nix/store/irwi4fr4cbwpivgvp7f7h5ql3z75ndx7-python3.13-deluged-2.2.0/share/pixmaps&#x27;: No such file or directory</pre>
