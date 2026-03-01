From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lib/licenses: init polyFormShield
Date: Sun, 01 Mar 2026 22:00:15 +0000
Message-ID: <495625.patch.0d802969707f@nixpkgs.nixlore.dev>
In-Reply-To: <495625@nixpkgs.nixlore.dev>
References: <495625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495625/commits/0d802969707fa4b5061512b5e543081f5c7068d6
X-GitHub-Login: enderfare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 9ca884c690cc..7c8c0f875528 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -1250,6 +1250,13 @@ lib.mapAttrs mkLicense (
       free = false;
     };
 
+    polyFormShield = {
+      fullName = "PolyForm Shield License 1.0.0";
+      url = "https://polyformproject.org/wp-content/uploads/2020/06/PolyForm-Shield-1.0.0.txt";
+      free = false;
+      redistributable = true;
+    };
+
     psfl = {
       spdxId = "Python-2.0";
       fullName = "Python Software Foundation License version 2";
