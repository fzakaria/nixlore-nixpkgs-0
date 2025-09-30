From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linux/common-config: disable Bcachefs configs for version >= 6.18
Date: Tue, 30 Sep 2025 10:03:23 +0000
Message-ID: <447434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447434
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bcachefs core code has been removed from upstream linux for 6.18.

Link: https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=f2c61db29f277b9c80de92102fc532cc247495cd

---
GitHub: https://github.com/NixOS/nixpkgs/pull/447434
base-commit: 2eb04b6bab957c40c9c834f0cdb7a793ea632543
