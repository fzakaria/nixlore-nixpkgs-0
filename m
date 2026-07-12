From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/77] fermyon-spin: drop `x86_64-darwin` from update script
Date: Sun, 12 Jul 2026 19:58:52 +0000
Message-ID: <541166.patch.abfb50022895@nixpkgs.nixlore.dev>
In-Reply-To: <541166@nixpkgs.nixlore.dev>
References: <541166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541166/commits/abfb500228958f8c387d04ca2a3ae6a77616e1f4
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/fermyon-spin/update.py | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/fe/fermyon-spin/update.py b/pkgs/by-name/fe/fermyon-spin/update.py
index 2a2129a5926e..7fbff7d295f2 100755
--- a/pkgs/by-name/fe/fermyon-spin/update.py
+++ b/pkgs/by-name/fe/fermyon-spin/update.py
@@ -7,7 +7,6 @@ from os.path import join, dirname
 # We set oldHash and newHash fields in the inner dict later.
 systems = {
   "x86_64-linux": {"os": "linux", "arch": "amd64"},
-  "x86_64-darwin": {"os": "macos", "arch": "amd64"},
   "aarch64-linux": {"os": "linux", "arch": "aarch64"},
   "aarch64-darwin": {"os": "macos", "arch": "aarch64"},
 }
