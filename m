From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_zulu_21.0.8_=E2=86=92_25.0.0?=
Date: Fri, 26 Sep 2025 01:00:23 +0000
Message-ID: <443811.c3336423862@nixpkgs.nixlore.dev>
In-Reply-To: <443811@nixpkgs.nixlore.dev>
References: <443811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443811#issuecomment-3336423862
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`zulu25` is available on `nixos-unstable` and `nixpkgs-unstable` as PR #443517 has been merged. (See https://nixpk.gs/pr-tracker.html?pr=443517)

For now `zulu` is still aliased to `zulu21`:
https://github.com/NixOS/nixpkgs/blob/e643668fd71b949c53f8626614b21ff71a07379d/pkgs/top-level/all-packages.nix#L5764

PR #443523 will alias `zulu` to `zulu25` but hasn't been merged yet because it is breaking 1 app on Darwin.
