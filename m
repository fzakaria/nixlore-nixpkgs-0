From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport 26.05] navidromePlugins: refactor to add buildNavidromeRustPlugin; lyrics-plugin: init at 8.1.0
Date: Thu, 24 Sep 2026 13:56:54 +0000
Message-ID: <566514.c5815513572@nixpkgs.nixlore.dev>
In-Reply-To: <566514@nixpkgs.nixlore.dev>
References: <566514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566514#issuecomment-5815513572
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 566514 --additional-package navidrome.passthru.tests --additional-package pkgsCross.wasi32.navidromePlugins`
Commit: `ecdd7a83468809bbe98c935bf31a5ee5586e89da`

---
### `x86_64-linux`

  ⏩ 3 packages marked as broken and skipped:

- navidromePlugins.discord-rich-presence
- navidromePlugins.apple-music
- navidromePlugins.listenbrainz-daily-playlist

  ⏩ 2 packages blacklisted:

- tests.nixos-functions.nixos-test
- nixos-install-tools

  ✅ 1 test built:

- navidrome.passthru.tests.navidrome

  ✅ 7 packages built:

- navidromePluginInstallHook
- pkgsCross.wasi32.navidromePlugins.discord-rich-presence
- pkgsCross.wasi32.navidromePlugins.apple-music
- pkgsCross.wasi32.navidromePlugins.audiomuseai
- nixpkgs-manual
- pkgsCross.wasi32.navidromePlugins.listenbrainz-daily-playlist
- pkgsCross.wasi32.navidromePlugins.lyrics-plugin
