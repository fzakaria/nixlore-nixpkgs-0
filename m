From: "dmkhitaryan" <dmkhitaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert 'flameshot: 13.3.0 -> 14.0rc1'
Date: Sat, 09 May 2026 07:35:17 +0000
Message-ID: <518301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518301
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to major change in screenshotting method, Flameshot reportedly works inconsistently for a variety of users. While in cases on Wayland this has been due to portal misconfiguration, for X11 users this has been more breaking without solutions. 

Considering the approaching release, it is best to revert the update.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/518301
base-commit: 5256cc66e5c9082055a4e5ee63ee86011b8f7fae
