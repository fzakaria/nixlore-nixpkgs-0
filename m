From: "Myzel394" <Myzel394@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildNavidromeGoPlugin: fix: pass args properly
Date: Sat, 03 Oct 2026 21:03:00 +0000
Message-ID: <569965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569965
X-GitHub-Login: Myzel394
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, some args are hardcoded and cannot be changed / extended when calling `buildNavidromeGoPlugin`. This PR fixes that. This is required for some plugins that need to add native dependencies for example, such as https://github.com/Myzel394/navidrome-musixmatch-plugin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/569965
base-commit: b69cec550feb5b12dbe1a130bd8bfafbf19c9196
