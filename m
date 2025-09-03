From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] licenses: add CNRI-Python
Date: Wed, 03 Sep 2025 00:15:11 +0000
Message-ID: <439748.patch.e3ffeb20ce36@nixpkgs.nixlore.dev>
In-Reply-To: <439748@nixpkgs.nixlore.dev>
References: <439748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439748/commits/e3ffeb20ce3666cee184bd39dea61772b13dc3b7
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index d5cab5fbcbf4..e0d143fd4278 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -466,6 +466,11 @@ lib.mapAttrs mkLicense (
       fullName = "Common Public License 1.0";
     };
 
+    cnri-python = {
+      spdxId = "CNRI-Python";
+      fullName = "CNRI Python License";
+    };
+
     cronyx = {
       spdxId = "Cronyx";
       fullName = "Cronyx License";
