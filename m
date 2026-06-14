From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: remove usage of CSC_IDENTITY_AUTO_DISCOVERY
Date: Sun, 14 Jun 2026 21:26:51 +0000
Message-ID: <523621.c4703131805@nixpkgs.nixlore.dev>
In-Reply-To: <523621@nixpkgs.nixlore.dev>
References: <523621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523621#issuecomment-4703131805
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 523621`
Commit: `f701f68ba0db315505da52c243e007922328de05`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- bitwarden-desktop

  :white_check_mark: 11 packages built:

- drawio
- drawio-headless
- gridtracker2
- kando
- mqtt-explorer
- pandoc-drawio-filter
- python313Packages.mkdocs-drawio-exporter
- python314Packages.mkdocs-drawio-exporter
- super-productivity
- teams-for-linux
- voicevox

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- bitwarden-desktop

  :white_check_mark: 11 packages built:

- drawio
- drawio-headless
- gridtracker2
- kando
- mqtt-explorer
- pandoc-drawio-filter
- python313Packages.mkdocs-drawio-exporter
- super-productivity
- python314Packages.mkdocs-drawio-exporter
- teams-for-linux
- voicevox

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- bitwarden-desktop

  :x: 1 package failed to build:

- super-productivity

  :white_check_mark: 12 packages built:

- drawio
- drawio-headless
- gridtracker2
- kando
- opencode-desktop
- mqtt-explorer
- pandoc-drawio-filter
- python313Packages.mkdocs-drawio-exporter
- python314Packages.mkdocs-drawio-exporter
- signal-desktop
- teams-for-linux
- voicevox

---

super-productivity
<pre>✅ procrastination-buster completed (2.1s)

📦 Processing sync-md...
  Building...
  ✅ Copied dist to assets (sync-md)
✅ sync-md completed (0.5s)

📦 Processing voice-reminder...
  ✅ Copied 3/3 files to assets
✅ voice-reminder completed (0.0s)

📦 Processing yesterday-tasks-plugin...
  ✅ Copied 4/4 files to assets
✅ yesterday-tasks-plugin completed (0.0s)

📊 Build Summary:
  Total packages: 15
  Successful: 15
  Total time: 7.3s
Assertion failed: (errno == EINTR), function uv__io_poll, file kqueue.c, line 279.</pre>
