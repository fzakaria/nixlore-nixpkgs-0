From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] just: 1.55.1 -> 1.56.0
Date: Sat, 11 Jul 2026 13:23:17 +0000
Message-ID: <540268.c4946170344@nixpkgs.nixlore.dev>
In-Reply-To: <540268@nixpkgs.nixlore.dev>
References: <540268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540268#issuecomment-4946170344
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 540268`
Commit: `471a77b25746b817a98ee1020e9a83a8d95f349e`

---
### `x86_64-linux`

  :x: 55 packages failed to build:

- aba
- catppuccin-cursors
- catppuccin-sddm
- celeste
- cosmic-app-library
- cosmic-applets
- cosmic-bg
- cosmic-comp
- cosmic-design-demo
- cosmic-edit
- cosmic-ext-applet-caffeine
- cosmic-ext-applet-external-monitor-brightness
- cosmic-ext-applet-minimon
- cosmic-ext-applet-privacy-indicator
- cosmic-ext-applet-sysinfo
- cosmic-ext-applet-weather
- cosmic-ext-calculator
- cosmic-ext-tweaks
- cosmic-files
- cosmic-greeter
- cosmic-icons
- cosmic-idle
- cosmic-initial-setup
- cosmic-launcher
- cosmic-monitor
- cosmic-notifications
- cosmic-osd
- cosmic-panel
- cosmic-player
- cosmic-randr
- cosmic-reader
- cosmic-screenshot
- cosmic-session
- cosmic-settings
- cosmic-store
- cosmic-term
- cosmic-workspaces-epoch
- examine
- find-billy
- forecast
- just
- kabeljau
- libcosmicAppHook
- miro
- oboete
- onagre
- open-scq30
- pop-launcher
- quick-webapps
- rofi-games
- ssh-openpgp-auth
- sshd-openpgp-auth
- tasks
- turnon
- xdg-desktop-portal-cosmic

---

just
<pre>
---- non_unicode::warn_for_non_unicode_justfile_path stdout ----

thread &#x27;non_unicode::warn_for_non_unicode_justfile_path&#x27; (7457) panicked at tests/non_unicode.rs:28:24:
called `Result::unwrap()` on an `Err` value: Os { code: 84, kind: Uncategorized, message: &quot;Invalid or incomplete multibyte or wide character&quot; }

---- non_unicode::warn_for_non_unicode_invocation_directory stdout ----

thread &#x27;non_unicode::warn_for_non_unicode_invocation_directory&#x27; (7456) panicked at tests/non_unicode.rs:11:24:
called `Result::unwrap()` on an `Err` value: Os { code: 84, kind: Uncategorized, message: &quot;Invalid or incomplete multibyte or wide character&quot; }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    non_unicode::warn_for_non_unicode_invocation_directory
    non_unicode::warn_for_non_unicode_justfile_path

test result: FAILED. 1757 passed; 2 failed; 18 ignored; 0 measured; 5 filtered out; finished in 0.73s

error: test failed, to rerun pass `--test integration`</pre>
