From: "lenny" <me@lenny.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] licenses: add liliq-p-1.1
Date: Wed, 11 Mar 2026 20:14:53 +0000
Message-ID: <499017.patch.877bfea9884f@nixpkgs.nixlore.dev>
In-Reply-To: <499017@nixpkgs.nixlore.dev>
References: <499017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499017/commits/877bfea9884f1ecd45e95e66936eaa85497c96d5
X-GitHub-Login: LennyPenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 9ca884c690cc..8bb363155995 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -970,6 +970,11 @@ lib.mapAttrs mkLicense (
       fullName = "libtiff License";
     };
 
+    liliq-p-11 = {
+      spdxId = "LiLiQ-P-1.1";
+      fullName = "Licence Libre du Québec – Permissive version 1.1";
+    };
+
     llgpl21 = {
       fullName = "Lisp LGPL; GNU Lesser General Public License version 2.1 with Franz Inc. preamble for clarification of LGPL terms in context of Lisp";
       url = "https://opensource.franz.com/preamble.html";
