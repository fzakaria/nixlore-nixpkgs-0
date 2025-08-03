From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wails: 2.10.1 -> 2.10.2
Date: Sun, 03 Aug 2025 21:35:00 +0000
Message-ID: <427099.c3148713324@nixpkgs.nixlore.dev>
In-Reply-To: <427099@nixpkgs.nixlore.dev>
References: <427099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427099#issuecomment-3148713324
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 427099`
Commit: `8059b99f2c04a00a77979ae4bcb5611a61b638ba`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- gui-for-clash
- gui-for-singbox
- snippetexpandergui
- tiny-rdm

  :x: 1 package failed to build:

- satisfactorymodmanager

  :white_check_mark: 1 package built:

- wails

---
### `aarch64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- gui-for-clash
- gui-for-singbox
- snippetexpandergui
- tiny-rdm

  :x: 1 package failed to build:

- satisfactorymodmanager

  :white_check_mark: 1 package built:

- wails

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- wails

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- wails

---

Error logs: `x86_64-linux`

satisfactorymodmanager
<pre>          # github.com/satisfactorymodding/SatisfactoryModManager/backend/wailsextras
          # [pkg-config --cflags  -- gtk+-3.0 webkit2gtk-4.0]
          Package webkit2gtk-4.0 was not found in the pkg-config search path.
          Perhaps you should add the directory containing `webkit2gtk-4.0.pc'
          to the PKG_CONFIG_PATH environment variable
          No package 'webkit2gtk-4.0' found

          exit status 1

  ERROR
          # github.com/satisfactorymodding/SatisfactoryModManager/backend/wailsextras
          # [pkg-config --cflags  -- gtk+-3.0 webkit2gtk-4.0]
          Package webkit2gtk-4.0 was not found in the pkg-config search path.
          Perhaps you should add the directory containing `webkit2gtk-4.0.pc'
          to the PKG_CONFIG_PATH environment variable
          No package 'webkit2gtk-4.0' found

          exit status 1
 ♥   If Wails is useful to you or your company, please consider sponsoring the project:
https://github.com/sponsors/leaanthony</pre>

---

Error logs: `aarch64-linux`

satisfactorymodmanager
<pre>          # github.com/satisfactorymodding/SatisfactoryModManager/backend/wailsextras
          # [pkg-config --cflags  -- gtk+-3.0 webkit2gtk-4.0]
          Package webkit2gtk-4.0 was not found in the pkg-config search path.
          Perhaps you should add the directory containing `webkit2gtk-4.0.pc'
          to the PKG_CONFIG_PATH environment variable
          No package 'webkit2gtk-4.0' found

          exit status 1

  ERROR
          # github.com/satisfactorymodding/SatisfactoryModManager/backend/wailsextras
          # [pkg-config --cflags  -- gtk+-3.0 webkit2gtk-4.0]
          Package webkit2gtk-4.0 was not found in the pkg-config search path.
          Perhaps you should add the directory containing `webkit2gtk-4.0.pc'
          to the PKG_CONFIG_PATH environment variable
          No package 'webkit2gtk-4.0' found

          exit status 1
 ♥   If Wails is useful to you or your company, please consider sponsoring the project:
https://github.com/sponsors/leaanthony</pre>
