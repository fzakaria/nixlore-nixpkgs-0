From: "Frozen Moon" <120668955+FrozenOverTheMoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] Updated licenses.nix with PolyForm Shield License
Date: Fri, 24 Jul 2026 21:07:50 +0000
Message-ID: <545388.patch.ae8fc532d61f@nixpkgs.nixlore.dev>
In-Reply-To: <545388@nixpkgs.nixlore.dev>
References: <545388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545388/commits/ae8fc532d61f55ab9e7b7ffe1ad30b3ba3cefbb6
X-GitHub-Login: FrozenOverTheMoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses/licenses.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/lib/licenses/licenses.nix b/lib/licenses/licenses.nix
index 01f530fa8044..c954f192615b 100644
--- a/lib/licenses/licenses.nix
+++ b/lib/licenses/licenses.nix
@@ -1309,6 +1309,14 @@ lib.mapAttrs mkLicense (
       fullName = "PHP License v3.01";
     };
 
+    polyFormShieldd100 = {
+      shortName = "polyform-shield-1.0.0";
+      fullName = "PolyForm Shield License 1.0.0";
+      url = "https://raw.githubusercontent.com/mak-kirkland/chronicler/v0.56.3-alpha/LICENSE";
+      free = false;
+      redistributable = true;
+    };
+
     postgresql = {
       spdxId = "PostgreSQL";
       fullName = "PostgreSQL License";
