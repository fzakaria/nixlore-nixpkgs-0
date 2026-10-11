From: =?utf-8?q?Na=C3=AFm_Camille_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/strings: remove misleading comment in concatLines
Date: Sun, 11 Oct 2026 11:59:08 +0000
Message-ID: <572782.patch.118cfa0400aa@nixpkgs.nixlore.dev>
In-Reply-To: <572782@nixpkgs.nixlore.dev>
References: <572782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572782/commits/118cfa0400aad3595d340195b88a2ceae6f2e0e7
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not true in general (e.g. integers are not converted to
strings), and the sense in which it is true is not specific to this
function.
---
 lib/strings.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index ccd8457289b5..c5ee47b31020 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -340,7 +340,7 @@ rec {
     # Inputs
 
     `list`
-    : List of strings. Any element that is not a string will be implicitly converted to a string.
+    : List of strings.
 
     # Type
 
