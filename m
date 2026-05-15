From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] lib.licenses: drop llgpl21
Date: Fri, 15 May 2026 11:50:44 +0000
Message-ID: <520411.patch.8a29e58f768b@nixpkgs.nixlore.dev>
In-Reply-To: <520411@nixpkgs.nixlore.dev>
References: <520411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520411/commits/8a29e58f768babd9e0bf72a9c5df841edcc581b9
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is just a combination of lgpl21 and llgpl licenses
---
 lib/licenses/licenses.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/lib/licenses/licenses.nix b/lib/licenses/licenses.nix
index 634d10708ff9..d9d3672957c7 100644
--- a/lib/licenses/licenses.nix
+++ b/lib/licenses/licenses.nix
@@ -1012,11 +1012,6 @@ lib.mapAttrs mkLicense (
       fullName = "Licence Libre du Québec – Permissive version 1.1";
     };
 
-    llgpl21 = {
-      fullName = "Lisp LGPL; GNU Lesser General Public License version 2.1 with Franz Inc. preamble for clarification of LGPL terms in context of Lisp";
-      url = "https://opensource.franz.com/preamble.html";
-    };
-
     llgplPreamble = {
       spdxId = "LLGPL";
       fullName = "LLGPL Preamble";
