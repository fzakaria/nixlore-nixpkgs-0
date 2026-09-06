From: "daimond113" <contact@daimond113.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/lib: show toSentenceCase's remainder lowering
Date: Sun, 06 Sep 2026 15:10:02 +0000
Message-ID: <560574.patch.a8cd7a2a1acb@nixpkgs.nixlore.dev>
In-Reply-To: <560574@nixpkgs.nixlore.dev>
References: <560574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560574/commits/a8cd7a2a1acb482cb75edcde672ed5f77bf167f2
X-GitHub-Login: daimond113
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/strings.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index 411e1729d7a7..0ca438711a47 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -1563,7 +1563,8 @@ rec {
   toUpper = replaceStrings lowerChars upperChars;
 
   /**
-    Converts the first character of a string `s` to upper-case.
+    Converts the first character of a string `s` to upper-case and leaves the
+    remainder lower-case.
 
     # Inputs
 
@@ -1581,8 +1582,8 @@ rec {
     ## `lib.strings.toSentenceCase` usage example
 
     ```nix
-    toSentenceCase "home"
-    => "Home"
+    toSentenceCase "welcome Home"
+    => "Welcome home"
     ```
 
     :::
