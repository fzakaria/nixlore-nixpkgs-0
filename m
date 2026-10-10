From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-spreed-signaling: add aarch64-linux & riscv64-linux
Date: Sat, 10 Oct 2026 08:48:36 +0000
Message-ID: <571712.c6095828287@nixpkgs.nixlore.dev>
In-Reply-To: <571712@nixpkgs.nixlore.dev>
References: <571712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571712#issuecomment-6095828287
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 571712`
Commit: `18102f35e1bb5b0c2137b8bfe2219ddcba864f81`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- nextcloud-spreed-signaling

---

nextcloud-spreed-signaling
<pre>github.com/fsnotify/fsnotify.(*kqueue).readEvents(0x5c21afab6040)
	/nix/var/nix/builds/nix-82305-3565144275/source/vendor/github.com/fsnotify/fsnotify/backend_kqueue.go:439 +0x8c
created by github.com/fsnotify/fsnotify.newBackend in goroutine 53
	/nix/var/nix/builds/nix-82305-3565144275/source/vendor/github.com/fsnotify/fsnotify/backend_kqueue.go:202 +0x1f0

goroutine 53 [chan receive, 9 minutes]:
github.com/strukturag/nextcloud-spreed-signaling/v2/security/internal.TestFileWatcher_ChangeSymlinkTarget(0x5c21afa15448)
	/nix/var/nix/builds/nix-82305-3565144275/source/security/internal/file_watcher_test.go:236 +0x4c4
testing.tRunner(0x5c21afa15448, 0x1012b8878)
	/nix/store/isqxa82c7f65sbhi51npr0547yz87bh5-go-1.26.8/share/go/src/testing/testing.go:2036 +0xc4
created by testing.(*T).Run in goroutine 1
	/nix/store/isqxa82c7f65sbhi51npr0547yz87bh5-go-1.26.8/share/go/src/testing/testing.go:2101 +0x3a8

goroutine 66 [select, 9 minutes]:
github.com/strukturag/nextcloud-spreed-signaling/v2/security/internal.(*FileWatcher).run(0x5c21afa9a2a0)
	/nix/var/nix/builds/nix-82305-3565144275/source/security/internal/file_watcher.go:141 +0xd8
created by github.com/strukturag/nextcloud-spreed-signaling/v2/security/internal.NewFileWatcher in goroutine 53
	/nix/var/nix/builds/nix-82305-3565144275/source/security/internal/file_watcher.go:85 +0x164
FAIL	github.com/strukturag/nextcloud-spreed-signaling/v2/security/internal	600.410s
FAIL</pre>
