From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbus-cpp: 5.0.4 -> 5.0.5
Date: Thu, 18 Sep 2025 11:07:28 +0000
Message-ID: <442308.r3238923734@nixpkgs.nixlore.dev>
In-Reply-To: <442308@nixpkgs.nixlore.dev>
References: <442308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442308#pullrequestreview-3238923734
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 442308`
Commit: `94ef8b69d6b96ddae090ca066a8896d74ce64bee`

---
### `x86_64-linux`

  :white_check_mark: 20 packages built:

- dbus-cpp
- dbus-cpp.dev
- dbus-cpp.doc
- dbus-cpp.examples
- lomiri.biometryd
- lomiri.biometryd.dev
- lomiri.lomiri
- lomiri.lomiri-filemanager-app
- lomiri.lomiri-music-app
- lomiri.lomiri-session
- lomiri.lomiri-system-settings
- lomiri.lomiri-system-settings-unwrapped
- lomiri.lomiri-system-settings-unwrapped.dev
- lomiri.mediascanner2
- lomiri.mediascanner2.dev
- lomiri.trust-store
- lomiri.trust-store.bin
- lomiri.trust-store.dev
- lomiri.trust-store.doc
- nixpkgs-manual

Most `.passthru.tests` pass.

The one on `dbus-cpp` fails because upstream forgot to bump the version number in one place. I'll add a commit to disable the version check for now and let them know about this.

`lomiri.lomiri-music-app` gets stuck, but I think this is unrelated to this bump. OCR issues again…
