From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] waylandpp: don't wrap `env.FONTCONFIG_FILE` string in list
Date: Sat, 21 Feb 2026 00:12:45 +0000
Message-ID: <492622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492622
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow-up to https://github.com/NixOS/nixpkgs/pull/492165

Fixes:
```
error: The `env` attribute set can only contain derivation, string, boolean or integer attributes. The `FONTCONFIG_FILE` attribute is of type list.
note: trace involved the following derivations:
 derivation 'man-paths'
 derivation 'android-studio-2025.2.3.9'
 derivation 'androidsdk'
 derivation 'androidsdk-tools'
 derivation 'android-sdk-emulator-36.3.10'
 derivation 'waylandpp-1.0.1'

---
GitHub: https://github.com/NixOS/nixpkgs/pull/492622
base-commit: 608a7f0f0760da6517c1b4d08190b04436db6ddf
