From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/28] azure-cli-extensions.artifact-signing: init at 1.0.0
Date: Mon, 23 Feb 2026 14:05:33 +0000
Message-ID: <493336.patch.142aaafe47d6@nixpkgs.nixlore.dev>
In-Reply-To: <493336@nixpkgs.nixlore.dev>
References: <493336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493336/commits/142aaafe47d6f0267b68b9dcfeac52529e9bc233
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azure-cli/extensions-generated.json | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/az/azure-cli/extensions-generated.json b/pkgs/by-name/az/azure-cli/extensions-generated.json
index accfb393c90e..6173a10c708b 100644
--- a/pkgs/by-name/az/azure-cli/extensions-generated.json
+++ b/pkgs/by-name/az/azure-cli/extensions-generated.json
@@ -111,6 +111,13 @@
     "hash": "sha256-re+iMmNO+fYl5j5oTGy4vm6OHATHytv5TIaYl2k6fVg=",
     "description": "Microsoft Azure Command-Line Tools ArizeAi Extension"
   },
+  "artifact-signing": {
+    "pname": "artifact-signing",
+    "version": "1.0.0",
+    "url": "https://azcliprod.blob.core.windows.net/cli-extensions/artifact_signing-1.0.0-py3-none-any.whl",
+    "hash": "sha256-u9BK1SQm5p6aJBkvL+Di7S21WuYfuRtrizoDA739DH8=",
+    "description": "Microsoft Azure Command-Line Tools Artifact Signing Extension"
+  },
   "astronomer": {
     "pname": "astronomer",
     "version": "1.0.1",
