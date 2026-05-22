From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: adbfs-rootless depends on fuse2
Date: Fri, 22 May 2026 12:59:42 +0000
Message-ID: <523023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523023
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`adbfs-rootless` depends on fuse (fuse2), which is being dropped in https://github.com/NixOS/nixpkgs/pull/521536.

cc @Aleksanaa @scolobb @lucc @Misaka13514 

AFAICT, `adbfs-rootless` only has one consumer: `adb-sync`, which is similar to `better-adb-sync`... Is it okay to drop both `adbfs-rootless` and `adb-sync`? 

Thank you!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/523023
