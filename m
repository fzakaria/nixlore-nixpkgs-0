From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaziPlugins: update on 2026-02-28
Date: Sat, 28 Feb 2026 17:33:45 +0000
Message-ID: <495258.c3977472682@nixpkgs.nixlore.dev>
In-Reply-To: <495258@nixpkgs.nixlore.dev>
References: <495258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495258#issuecomment-3977472682
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 495258`
Commit: [`f4a310e279ef47da70992cad8b637114ef0d58c8`](https://github.com/NixOS/nixpkgs/commit/f4a310e279ef47da70992cad8b637114ef0d58c8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f4a310e279ef47da70992cad8b637114ef0d58c8..pull/495258/head))
Merge: [`e6094d4afca7530a103e3bafa86c91f1a0eb9570`](https://github.com/NixOS/nixpkgs/commit/e6094d4afca7530a103e3bafa86c91f1a0eb9570)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/22525456794

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-495258-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/7nv9igr0bb557ya7x03lw5jw5sx8fjk3-chmod.yazi-26.1.22-unstable-2026-02-27 \
  /nix/store/r5cgfwyfv1jhghf6781k85wzri3ks4jh-drag.yazi-0-unstable-2026-02-21 \
  /nix/store/i07wwmhhywawkar5szb3n6z79xjk1rav-git.yazi-26.1.22-unstable-2026-02-27 \
  /nix/store/zkgvc6ccfd3lfp14a4fljy4dhdw1w5wr-mediainfo.yazi-25.5.31-unstable-2026-02-22 \
  /nix/store/341mq2algf6x92xg0nb3sdqikn18mfhg-rsync.yazi-0-unstable-2026-02-28
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-495258-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/z07va9fjcjf0n5d4mh4nrix0hgakj41b-chmod.yazi-26.1.22-unstable-2026-02-27 \
  /nix/store/mwnrmsi7iyxzs8x3knqiv55v3gma49ki-drag.yazi-0-unstable-2026-02-21 \
  /nix/store/f3xxyamigja90vfrs3g5c5nd2gignvx0-git.yazi-26.1.22-unstable-2026-02-27 \
  /nix/store/wzgkpg89r7xw073diya0mjfa6n5jb5fv-mediainfo.yazi-25.5.31-unstable-2026-02-22 \
  /nix/store/d9z0jj3k3v3m1w2in473d8hqy20xjpiy-rsync.yazi-0-unstable-2026-02-28
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-495258-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/6cviyln5c71zc5wha938pdj8a11ywfyx-chmod.yazi-26.1.22-unstable-2026-02-27 \
  /nix/store/bffa81zc0qg4iqv8b93vjbq42rynjy0g-drag.yazi-0-unstable-2026-02-21 \
  /nix/store/jq6dl5q7mn2ap1csx4zhipc8yb5vp9j0-git.yazi-26.1.22-unstable-2026-02-27 \
  /nix/store/bb4v22lhqqcbv53v3c7iv92pkx3pndxc-mactag.yazi-26.1.22-unstable-2026-02-27 \
  /nix/store/5ijnn259khl41ycrhpndj7pqc4vmfk4d-mediainfo.yazi-25.5.31-unstable-2026-02-22 \
  /nix/store/f6gppa0q5293nnsi4a76izhyhvvgkxq2-rsync.yazi-0-unstable-2026-02-28
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-495258-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/k9048fssrrf6cf1840h2v24c3hnyp8sa-chmod.yazi-26.1.22-unstable-2026-02-27 \
  /nix/store/p6g710nplzif072182g9y5yxq0f3b001-drag.yazi-0-unstable-2026-02-21 \
  /nix/store/xazbdm2sabvzzr35ngacc2fw9lcmwlfi-git.yazi-26.1.22-unstable-2026-02-27 \
  /nix/store/5pjkzxdpbrzca57xg7698rks9vflcp7a-mactag.yazi-26.1.22-unstable-2026-02-27 \
  /nix/store/bicqbnbvq0cysvxba6j79q1n2lvc1vcj-mediainfo.yazi-25.5.31-unstable-2026-02-22 \
  /nix/store/kyg95i913ag6lyx996g1kwr0br14w3vp-rsync.yazi-0-unstable-2026-02-28
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- yaziPlugins.gitui

  :white_check_mark: 5 packages built:

- yaziPlugins.chmod
- yaziPlugins.drag
- yaziPlugins.git
- yaziPlugins.mediainfo
- yaziPlugins.rsync

---

Error logs: `x86_64-linux`

yaziPlugins.gitui
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/ag6r13fdx1ihr0xz1ggd9vyhi2p4zzvn-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
mv: cannot stat &#x27;/nix/store/7y1hhdhwdnv7w528aa5c2fc9476ngcxf-gitui.yazi-0-unstable-2026-02-24/init.lua&#x27;: No such file or directory</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- yaziPlugins.gitui

  :white_check_mark: 5 packages built:

- yaziPlugins.chmod
- yaziPlugins.drag
- yaziPlugins.git
- yaziPlugins.mediainfo
- yaziPlugins.rsync

---

Error logs: `aarch64-linux`

yaziPlugins.gitui
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/ag6r13fdx1ihr0xz1ggd9vyhi2p4zzvn-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
mv: cannot stat &#x27;/nix/store/x3y4azwgn8300707ndz01yrsl6ii5rh3-gitui.yazi-0-unstable-2026-02-24/init.lua&#x27;: No such file or directory</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- yaziPlugins.gitui

  :white_check_mark: 6 packages built:

- yaziPlugins.chmod
- yaziPlugins.drag
- yaziPlugins.git
- yaziPlugins.mactag
- yaziPlugins.mediainfo
- yaziPlugins.rsync

---

Error logs: `x86_64-darwin`

yaziPlugins.gitui
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/ag6r13fdx1ihr0xz1ggd9vyhi2p4zzvn-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
mv: cannot stat &#x27;/nix/store/c7zg01vdwdyx4cmn9rqa6myi3panj7fm-gitui.yazi-0-unstable-2026-02-24/init.lua&#x27;: No such file or directory</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- yaziPlugins.gitui

  :white_check_mark: 6 packages built:

- yaziPlugins.chmod
- yaziPlugins.drag
- yaziPlugins.git
- yaziPlugins.mactag
- yaziPlugins.mediainfo
- yaziPlugins.rsync

---

Error logs: `aarch64-darwin`

yaziPlugins.gitui
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/ag6r13fdx1ihr0xz1ggd9vyhi2p4zzvn-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
mv: cannot stat &#x27;/nix/store/pc4z0nc670yzsixgvchgvqcxxivbr18p-gitui.yazi-0-unstable-2026-02-24/init.lua&#x27;: No such file or directory</pre>
