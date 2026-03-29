From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtorrent-rasterbar: 2.0.11 -> 2.0.12
Date: Sun, 29 Mar 2026 03:27:59 +0000
Message-ID: <504569.c4149334538@nixpkgs.nixlore.dev>
In-Reply-To: <504569@nixpkgs.nixlore.dev>
References: <504569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504569#issuecomment-4149334538
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504569`
Commit: [`85cb4f8ce57fa34b765c06beb24cbd327ad6510a`](https://github.com/NixOS/nixpkgs/commit/85cb4f8ce57fa34b765c06beb24cbd327ad6510a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/85cb4f8ce57fa34b765c06beb24cbd327ad6510a..pull/504569/head))
Merge: [`8b8a391b58d122eb91a498344b00aafe421723f0`](https://github.com/NixOS/nixpkgs/commit/8b8a391b58d122eb91a498344b00aafe421723f0)

Logs: https://github.com/kybe236/nixpkgs-review-gha/actions/runs/23699655668

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- tribler
- tribler.dist

  :white_check_mark: 14 packages built:

- btfs
- deluge (deluge-2_x, deluge-gtk)
- deluge.dist (deluge-2_x.dist)
- deluged
- deluged.dist
- libtorrent-rasterbar (libtorrent-rasterbar-2_0_x)
- libtorrent-rasterbar.dev (libtorrent-rasterbar-2_0_x.dev)
- libtorrent-rasterbar.python (libtorrent-rasterbar-2_0_x.python, python313Packages.libtorrent-rasterbar, python313Packages.libtorrent-rasterbar.dev, python313Packages.libtorrent-rasterbar.python)
- python314Packages.libtorrent-rasterbar (python314Packages.libtorrent-rasterbar.dev, python314Packages.libtorrent-rasterbar.python)
- qbittorrent
- qbittorrent-enhanced
- qbittorrent-enhanced-nox
- qbittorrent-nox
- vlc-bittorrent

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- tribler
- tribler.dist

  :white_check_mark: 14 packages built:

- btfs
- deluge (deluge-2_x, deluge-gtk)
- deluge.dist (deluge-2_x.dist)
- deluged
- deluged.dist
- libtorrent-rasterbar (libtorrent-rasterbar-2_0_x)
- libtorrent-rasterbar.dev (libtorrent-rasterbar-2_0_x.dev)
- libtorrent-rasterbar.python (libtorrent-rasterbar-2_0_x.python, python313Packages.libtorrent-rasterbar, python313Packages.libtorrent-rasterbar.dev, python313Packages.libtorrent-rasterbar.python)
- python314Packages.libtorrent-rasterbar (python314Packages.libtorrent-rasterbar.dev, python314Packages.libtorrent-rasterbar.python)
- qbittorrent
- qbittorrent-enhanced
- qbittorrent-enhanced-nox
- qbittorrent-nox
- vlc-bittorrent

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- deluged
- deluged.dist

  :white_check_mark: 11 packages built:

- btfs
- deluge (deluge-2_x, deluge-gtk)
- deluge.dist (deluge-2_x.dist)
- libtorrent-rasterbar (libtorrent-rasterbar-2_0_x)
- libtorrent-rasterbar.dev (libtorrent-rasterbar-2_0_x.dev)
- libtorrent-rasterbar.python (libtorrent-rasterbar-2_0_x.python, python313Packages.libtorrent-rasterbar, python313Packages.libtorrent-rasterbar.dev, python313Packages.libtorrent-rasterbar.python)
- python314Packages.libtorrent-rasterbar (python314Packages.libtorrent-rasterbar.dev, python314Packages.libtorrent-rasterbar.python)
- qbittorrent
- qbittorrent-enhanced
- qbittorrent-enhanced-nox
- qbittorrent-nox

---

Error logs: `x86_64-darwin`

deluged
<pre>adding &#x27;deluge/ui/web/themes/images/gray/window/top-bottom.png&#x27;
adding &#x27;deluge-2.2.0.dist-info/licenses/AUTHORS&#x27;
adding &#x27;deluge-2.2.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;deluge-2.2.0.dist-info/METADATA&#x27;
adding &#x27;deluge-2.2.0.dist-info/WHEEL&#x27;
adding &#x27;deluge-2.2.0.dist-info/entry_points.txt&#x27;
adding &#x27;deluge-2.2.0.dist-info/top_level.txt&#x27;
adding &#x27;deluge-2.2.0.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-x86_64/wheel
Finished executing setuptoolsBuildPhase
Running phase: glibPreInstallPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;glibPreInstallPhase&quot; }
Running phase: glibPreInstallPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;glibPreInstallPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Executing pypaInstallPhase
Successfully installed deluge-2.2.0-py3-none-any.whl
rm: cannot remove &#x27;/nix/store/47gyi7mpsk9krgfdhqdm1sdvslkr7vva-python3.13-deluged-2.2.0/share/icons&#x27;: No such file or directory
rm: cannot remove &#x27;/nix/store/47gyi7mpsk9krgfdhqdm1sdvslkr7vva-python3.13-deluged-2.2.0/share/pixmaps&#x27;: No such file or directory</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- deluged
- deluged.dist

  :white_check_mark: 11 packages built:

- btfs
- deluge (deluge-2_x, deluge-gtk)
- deluge.dist (deluge-2_x.dist)
- libtorrent-rasterbar (libtorrent-rasterbar-2_0_x)
- libtorrent-rasterbar.dev (libtorrent-rasterbar-2_0_x.dev)
- libtorrent-rasterbar.python (libtorrent-rasterbar-2_0_x.python, python313Packages.libtorrent-rasterbar, python313Packages.libtorrent-rasterbar.dev, python313Packages.libtorrent-rasterbar.python)
- python314Packages.libtorrent-rasterbar (python314Packages.libtorrent-rasterbar.dev, python314Packages.libtorrent-rasterbar.python)
- qbittorrent
- qbittorrent-enhanced
- qbittorrent-enhanced-nox
- qbittorrent-nox

---

Error logs: `aarch64-darwin`

deluged
<pre>adding &#x27;deluge/ui/web/themes/images/gray/window/top-bottom.png&#x27;
adding &#x27;deluge-2.2.0.dist-info/licenses/AUTHORS&#x27;
adding &#x27;deluge-2.2.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;deluge-2.2.0.dist-info/METADATA&#x27;
adding &#x27;deluge-2.2.0.dist-info/WHEEL&#x27;
adding &#x27;deluge-2.2.0.dist-info/entry_points.txt&#x27;
adding &#x27;deluge-2.2.0.dist-info/top_level.txt&#x27;
adding &#x27;deluge-2.2.0.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-arm64/wheel
Finished executing setuptoolsBuildPhase
Running phase: glibPreInstallPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;glibPreInstallPhase&quot; }
Running phase: glibPreInstallPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;glibPreInstallPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Executing pypaInstallPhase
Successfully installed deluge-2.2.0-py3-none-any.whl
rm: cannot remove &#x27;/nix/store/s7nr7i9vfg9m180nfaij49209d01cfjv-python3.13-deluged-2.2.0/share/icons&#x27;: No such file or directory
rm: cannot remove &#x27;/nix/store/s7nr7i9vfg9m180nfaij49209d01cfjv-python3.13-deluged-2.2.0/share/pixmaps&#x27;: No such file or directory</pre>
