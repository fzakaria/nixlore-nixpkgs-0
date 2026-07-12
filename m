From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/77] electron-bin: drop `x86_64-darwin` from update script
Date: Sun, 12 Jul 2026 19:58:47 +0000
Message-ID: <541166.patch.464931110abd@nixpkgs.nixlore.dev>
In-Reply-To: <541166@nixpkgs.nixlore.dev>
References: <541166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541166/commits/464931110abd1c86948fe2aaa1f8510254e4f34d
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/electron/binary/update.py | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/tools/electron/binary/update.py b/pkgs/development/tools/electron/binary/update.py
index 67efba73c362..1ee10323df6e 100755
--- a/pkgs/development/tools/electron/binary/update.py
+++ b/pkgs/development/tools/electron/binary/update.py
@@ -47,7 +47,6 @@ systems = {
     "x86_64-linux": "linux-x64",
     "armv7l-linux": "linux-armv7l",
     "aarch64-linux": "linux-arm64",
-    "x86_64-darwin": "darwin-x64",
     "aarch64-darwin": "darwin-arm64",
 }
 
