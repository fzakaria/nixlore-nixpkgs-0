From: "jefrwld" <jeffrey.freiwald98@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.attrsets: fix typo in attrVals documentation: 'attribitue' -> 'attribute'
Date: Tue, 12 Aug 2025 17:46:09 +0000
Message-ID: <433148.patch.37c19df121ee@nixpkgs.nixlore.dev>
In-Reply-To: <433148@nixpkgs.nixlore.dev>
References: <433148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433148/commits/37c19df121ee90a2903b00169fb56d70acfefd58
X-GitHub-Login: jefrwld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 124c22a885e1..c68806912321 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -509,7 +509,7 @@ rec {
 
     `nameList`
 
-    : The list of attributes to fetch from `set`. Each attribute name must exist on the attrbitue set
+    : The list of attributes to fetch from `set`. Each attribute name must exist on the attribute set
 
     `set`
 
