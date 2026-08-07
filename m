From: "7c6f434c" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.licenses.llgplPreamble: document in a comment
Date: Fri, 07 Aug 2026 15:09:59 +0000
Message-ID: <550207.patch.a75bf2a12b29@nixpkgs.nixlore.dev>
In-Reply-To: <550207@nixpkgs.nixlore.dev>
References: <550207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550207/commits/a75bf2a12b29c6fc976fb73158bb719afd1595c0
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses/licenses.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/licenses/licenses.nix b/lib/licenses/licenses.nix
index 673d0dffdd49..018cdbe3998e 100644
--- a/lib/licenses/licenses.nix
+++ b/lib/licenses/licenses.nix
@@ -1046,7 +1046,7 @@ lib.mapAttrs mkLicense (
 
     llgplPreamble = {
       spdxId = "LLGPL";
-      fullName = "LLGPL Preamble";
+      fullName = "LLGPL Preamble"; # Only used together with LGPL (clarifying C-centric terms of LGPL in context of Lisp), SPDX tracks it separately
     };
 
     llvm-exception = {
