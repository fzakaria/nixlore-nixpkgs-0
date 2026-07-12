From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/77] mirrord: drop `x86_64-darwin` from update script
Date: Sun, 12 Jul 2026 19:58:49 +0000
Message-ID: <541166.patch.0e752287b7dd@nixpkgs.nixlore.dev>
In-Reply-To: <541166@nixpkgs.nixlore.dev>
References: <541166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541166/commits/0e752287b7dd6bce378fb9096eca10d903eb3073
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mirrord/update.py | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/mi/mirrord/update.py b/pkgs/by-name/mi/mirrord/update.py
index 5756363cfc7c..580aafb451c2 100755
--- a/pkgs/by-name/mi/mirrord/update.py
+++ b/pkgs/by-name/mi/mirrord/update.py
@@ -12,7 +12,6 @@ platforms = {
     "x86_64-linux": "linux_x86_64",
     "aarch64-linux": "linux_aarch64",
     "aarch64-darwin": "mac_universal",
-    "x86_64-darwin": "mac_universal",
 }
 
 if __name__ == "__main__":
