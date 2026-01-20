From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_android-translation-layer:_0-unstable-2025-09-1?= =?utf-8?q?4_->_0-unstable-2026-0=E2=80=A6?=
Date: Tue, 20 Jan 2026 07:51:12 +0000
Message-ID: <480230.c3771506870@nixpkgs.nixlore.dev>
In-Reply-To: <480230@nixpkgs.nixlore.dev>
References: <480230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480230#issuecomment-3771506870
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@onny

 android app startup working:

https://github.com/user-attachments/assets/34f2bfec-2468-42fc-94e8-29521d2ea636
```
$  wget https://f-droid.org/repo/net.youapps.calcyou_6.apk
$ export NIXPKGS_ALLOW_UNFREE=1
$ nix run .\#android-translation-layer net.youapps.calcyou_6.apk --impure
```
