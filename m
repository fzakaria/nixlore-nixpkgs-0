From: "yuxqiu" <yuxqiu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lowfi: set ALSA_PLUGIN_DIR
Date: Sun, 05 Apr 2026 04:54:21 +0000
Message-ID: <506870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506870
X-GitHub-Login: yuxqiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On non-NixOS, lowfi fails to open because ALSA can’t find plugin shared objects (e.g. pipewire/pulse) under the default alsa-lib path. Set ALSA_PLUGIN_DIR to alsa-plugins via a wrapper to make those plugins discoverable.

Fixes #471445.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/506870
base-commit: 8a35203930b2ab159f3340fb2bdc56dbebf4b304
