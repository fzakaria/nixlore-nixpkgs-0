From: "Gleb Smirnov" <glebsmirnov0708@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add liferooter
Date: Fri, 14 Nov 2025 23:31:46 +0000
Message-ID: <461759.patch.c3c8bc816a3f@nixpkgs.nixlore.dev>
In-Reply-To: <461759@nixpkgs.nixlore.dev>
References: <461759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461759/commits/c3c8bc816a3fd36436e6345f5862b6e2d7e38797
X-GitHub-Login: liferooter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 42ef5cb5a819..35745cf3dedf 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14745,6 +14745,18 @@
     matrix = "@libjared:matrix.org";
     name = "Jared Perry";
   };
+  liferooter = {
+    name = "Gleb Smirnov";
+    github = "liferooter";
+    githubId = 54807745;
+    email = "glebsmirnov0708@gmail.com";
+    matrix = "@liferooter:vanutp.dev";
+    keys = [
+      {
+        fingerprint = "B793 3BBD DE3F 524F 69BD  CEAB FF5A EB4C 68AC 0F8D";
+      }
+    ];
+  };
   liff = {
     email = "liff@iki.fi";
     github = "liff";
