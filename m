From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.license: add JSON
Date: Fri, 08 May 2026 10:51:52 +0000
Message-ID: <518023.patch.1a3f63b09c8d@nixpkgs.nixlore.dev>
In-Reply-To: <518023@nixpkgs.nixlore.dev>
References: <518023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518023/commits/1a3f63b09c8d976835be6f3a8ebfcab0e4798530
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses/licenses.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/lib/licenses/licenses.nix b/lib/licenses/licenses.nix
index 8e40dacdbeb3..b15de0251abb 100644
--- a/lib/licenses/licenses.nix
+++ b/lib/licenses/licenses.nix
@@ -865,6 +865,12 @@ lib.mapAttrs mkLicense (
       fullName = "ISC License";
     };
 
+    json = {
+      spdxId = "JSON";
+      fullName = "JSON License";
+      free = false;
+    };
+
     databricks = {
       fullName = "Databricks License";
       url = "https://www.databricks.com/legal/db-license";
