From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] navidromePlugins: refactor to add buildNavidromeRustPlugin; lyrics-plugin: init at 8.1.0
Date: Thu, 03 Sep 2026 15:35:53 +0000
Message-ID: <541813.c5528137295@nixpkgs.nixlore.dev>
In-Reply-To: <541813@nixpkgs.nixlore.dev>
References: <541813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541813#issuecomment-5528137295
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 541813 --checkout commit --package navidrome.passthru.tests --package pkgsCross.wasi32.navidromePlugins`
Commit: `cfbd51ada4813e15e0c964d52c45cb9ace2b1f99`

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- navidrome.passthru.tests.navidrome
- pkgsCross.wasi32.navidromePlugins.apple-music
- pkgsCross.wasi32.navidromePlugins.audiomuseai
- pkgsCross.wasi32.navidromePlugins.discord-rich-presence
- pkgsCross.wasi32.navidromePlugins.listenbrainz-daily-playlist
- pkgsCross.wasi32.navidromePlugins.lyrics-plugin

---
### `aarch64-linux`

  :x: 1 package failed to build:

- navidrome.passthru.tests.navidrome

  :white_check_mark: 5 packages built:

- pkgsCross.wasi32.navidromePlugins.apple-music
- pkgsCross.wasi32.navidromePlugins.audiomuseai
- pkgsCross.wasi32.navidromePlugins.discord-rich-presence
- pkgsCross.wasi32.navidromePlugins.listenbrainz-daily-playlist
- pkgsCross.wasi32.navidromePlugins.lyrics-plugin

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- navidrome.passthru.tests.navidrome

  :white_check_mark: 5 packages built:

- pkgsCross.wasi32.navidromePlugins.apple-music
- pkgsCross.wasi32.navidromePlugins.audiomuseai
- pkgsCross.wasi32.navidromePlugins.discord-rich-presence
- pkgsCross.wasi32.navidromePlugins.listenbrainz-daily-playlist
- pkgsCross.wasi32.navidromePlugins.lyrics-plugin

---

navidrome.passthru.tests.navidrome
<pre>    ^
  File &quot;/nix/store/ifid8v1phbdldw2n5l1p1v3an4s9p3q8-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 370, in systemctl
    return self.execute(f&quot;systemctl {q}&quot;)
           ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/ifid8v1phbdldw2n5l1p1v3an4s9p3q8-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 722, in execute
    return self._execute(
           ~~~~~~~~~~~~~^
        command=command,
        ^^^^^^^^^^^^^^^^
    ...&lt;2 lines&gt;...
        timeout=as_timedelta(timeout) if timeout is not None else None,
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/ifid8v1phbdldw2n5l1p1v3an4s9p3q8-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 983, in _execute
    self.connect()
    ~~~~~~~~~~~~^^
  File &quot;/nix/store/ifid8v1phbdldw2n5l1p1v3an4s9p3q8-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 1172, in connect
    raise RuntimeError(&quot;Shell did not start in time&quot;)
RuntimeError: Shell did not start in time</pre>
