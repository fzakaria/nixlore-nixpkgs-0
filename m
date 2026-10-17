From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] weechat: replace patch
Date: Sat, 17 Oct 2026 21:59:58 +0000
Message-ID: <575417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575417
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace our bespoke patch for upstream issue https://github.com/weechat/weechat/issues/2031 with the new upstream patch. This ensures that the patch gets removed the next time weechat is updated, and it might also fix other issues.

Tested on Linux and Darwin.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/575417
base-commit: e3bebcac25baa3cd48edf37703a563336a435d32
