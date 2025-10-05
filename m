From: "username-generic" <username-generic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ANDROID_HOME is not actually deprecated, ANDROID_SDK_ROOT is.
Date: Sun, 05 Oct 2025 23:21:14 +0000
Message-ID: <448975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448975
X-GitHub-Login: username-generic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The some comments in this repository state that `ANDROID_HOME` should be replaced with `ANDROID_SDK_ROOT`, but Android's documentation states [it's the other way around](https://developer.android.com/tools/variables#envar).

Assuming this won't break compatibility, all cases of `ANDROID_SDK_ROOT` should be replaced with `ANDROID_HOME` and the following comments should be also corrected:

https://github.com/NixOS/nixpkgs/blob/20fcd7d4acc344adae24916809a030217e7ca7b6/pkgs/development/mobile/androidenv/examples/shell.nix#L128
https://github.com/NixOS/nixpkgs/blob/20fcd7d4acc344adae24916809a030217e7ca7b6/pkgs/development/mobile/androidenv/examples/shell-without-emulator.nix#L86
https://github.com/NixOS/nixpkgs/blob/20fcd7d4acc344adae24916809a030217e7ca7b6/pkgs/development/mobile/androidenv/examples/shell-with-emulator.nix#L96
https://github.com/NixOS/nixpkgs/blob/20fcd7d4acc344adae24916809a030217e7ca7b6/pkgs/development/mobile/androidenv/examples/shell-ifd.nix#L50

---
GitHub: https://github.com/NixOS/nixpkgs/issues/448975
