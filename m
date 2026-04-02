From: "zendo" <zendo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] museeks: 0.23.1 -> 0.23.4
Date: Thu, 02 Apr 2026 15:03:13 +0000
Message-ID: <506035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506035
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

update version and fix:
```
[stream_server] Audio stream server started on port 34475
[2026-04-02][14:45:40][INFO][museeks::plugins::db] Run possible migrations
[2026-04-02][14:45:40][INFO][museeks] Main window built
[2026-04-02][14:45:40][INFO][museeks::plugins::default_view] Navigating to '/library'
[2026-04-02][14:45:40][INFO][webview] [DatabaseBridge] getAllTracks (5ms)
[2026-04-02][14:45:40][INFO][webview] [DatabaseBridge] getAllPlaylists (5ms)
[2026-04-02][14:45:40][INFO][webview:o@tauri://localhost/assets/index-DshpMyt9.js:74:1629] Navigated to: /library
[2026-04-02][14:45:40][INFO][webview] [DatabaseBridge] getAllTracks (24ms)
[2026-04-02][14:45:40][INFO][webview:qL@tauri://localhost/assets/index-DshpMyt9.js:24:41198] UI is ready!
[2026-04-02][14:45:41][INFO][webview] [DatabaseBridge] getAllTracks (74ms)
[2026-04-02][14:45:41][INFO][webview] [DatabaseBridge] getAllPlaylists (74ms)
GStreamer element appsink not found. Please install it.
GStreamer element autoaudiosink not found. Please install it

(WebKitWebProcess:62274): GLib-GObject-CRITICAL **: 22:45:46.272: invalid (NULL) pointer instance
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/506035
base-commit: a82609b32de6b94ceb726ba139e9cd9cd2c903b1
