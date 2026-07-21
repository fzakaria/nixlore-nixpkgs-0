From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitignore: add AGENTS.md and CLAUDE.md
Date: Tue, 21 Jul 2026 23:57:28 +0000
Message-ID: <544374.patch.9b6be193ad98@nixpkgs.nixlore.dev>
In-Reply-To: <544374@nixpkgs.nixlore.dev>
References: <544374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544374/commits/9b6be193ad9828f16256dedb593624998a2356ed
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .gitignore | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.gitignore b/.gitignore
index 4327aeb119e5..4792063f47d8 100644
--- a/.gitignore
+++ b/.gitignore
@@ -27,6 +27,9 @@ tags
 .mypy_cache
 __pycache__
 
+/AGENTS.md
+/CLAUDE.md
+
 /pkgs/development/libraries/qt-5/*/tmp/
 /pkgs/desktops/kde-5/*/tmp/
 /pkgs/development/mobile/androidenv/xml/*
