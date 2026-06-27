From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [Backport release-26.05] glycin-thumbnailer: init at 2.1.1
Date: Sat, 27 Jun 2026 07:17:44 +0000
Message-ID: <535267.c4815785066@nixpkgs.nixlore.dev>
In-Reply-To: <535267@nixpkgs.nixlore.dev>
References: <535267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535267#issuecomment-4815785066
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failures are due to bwrap not working correctly in GHA.

## `nixpkgs-review` result for [#535267](https://github.com/NixOS/nixpkgs/pull/535267)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 535267`
Commit: [`639161f5595e0c132e43dd928e58bdbfe547520f`](https://github.com/NixOS/nixpkgs/commit/639161f5595e0c132e43dd928e58bdbfe547520f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/639161f5595e0c132e43dd928e58bdbfe547520f..pull/535267/head))
Merge: [`522aa91c3109b5a29fd6bb8082815d5caf034e0b`](https://github.com/NixOS/nixpkgs/commit/522aa91c3109b5a29fd6bb8082815d5caf034e0b)

Logs: https://github.com/thunze/nixpkgs-review-gha/actions/runs/28189682046

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- constrict
- gst-thumbnailers

  :white_check_mark: 30 packages built:

- adapta-gtk-theme
- bazaar
- fotema
- fractal
- gelly
- glycin-loaders
- glycin-thumbnailer
- gnome-browser-connector
- gnome-session
- gnome-shell
- gnome-tweaks
- gnome.nixos-gsettings-overrides
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- highscore
- loupe
- marble-shell-theme
- matrix-gtk-theme
- mojave-gtk-theme
- newsflash
- pantheon.elementary-session-settings
- phosh
- phosh-mobile-settings
- recordbox
- snapshot
- themechanger
- tokyonight-gtk-theme
- turntable
- valent
- vimix-gtk-themes

---

gst-thumbnailers
<pre>
failures:
    test_audio_thumbnailer
    test_video_thumbnailer

test result: FAILED. 1 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 2.80s

error: test failed, to rerun pass `--test test`

1/1 gst-thumbnailers:Cargo tests (main application) FAIL           307.03s   exit status 101

Summary of Failures:

1/1 gst-thumbnailers:Cargo tests (main application) FAIL           307.03s   exit status 101

Ok:                0
Fail:              1

Full log written to /build/source/build/meson-logs/testlog.txt</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- constrict
- gst-thumbnailers

  :white_check_mark: 30 packages built:

- adapta-gtk-theme
- bazaar
- fotema
- fractal
- gelly
- glycin-loaders
- glycin-thumbnailer
- gnome-browser-connector
- gnome-session
- gnome-shell
- gnome-tweaks
- gnome.nixos-gsettings-overrides
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- highscore
- loupe
- marble-shell-theme
- matrix-gtk-theme
- mojave-gtk-theme
- newsflash
- pantheon.elementary-session-settings
- phosh
- phosh-mobile-settings
- recordbox
- snapshot
- themechanger
- tokyonight-gtk-theme
- turntable
- valent
- vimix-gtk-themes

---

gst-thumbnailers
<pre>
failures:
    test_audio_thumbnailer
    test_video_thumbnailer

test result: FAILED. 1 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 2.44s

error: test failed, to rerun pass `--test test`

1/1 gst-thumbnailers:Cargo tests (main application) FAIL           182.97s   exit status 101

Summary of Failures:

1/1 gst-thumbnailers:Cargo tests (main application) FAIL           182.97s   exit status 101

Ok:                0
Fail:              1

Full log written to /build/source/build/meson-logs/testlog.txt</pre>
