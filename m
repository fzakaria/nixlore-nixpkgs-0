From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icu*: enable strictDeps, enable structuredAttrs
Date: Fri, 14 Aug 2026 15:39:09 +0000
Message-ID: <552686.patch.69d9691be6b5@nixpkgs.nixlore.dev>
In-Reply-To: <552686@nixpkgs.nixlore.dev>
References: <552686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552686/commits/69d9691be6b5c413eb8b7a2f5a3bd5ebc0c9f634
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/icu/make-icu.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/icu/make-icu.nix b/pkgs/development/libraries/icu/make-icu.nix
index e97f986af205..7dd0310648ea 100644
--- a/pkgs/development/libraries/icu/make-icu.nix
+++ b/pkgs/development/libraries/icu/make-icu.nix
@@ -81,6 +81,9 @@ let
 
     enableParallelBuilding = true;
 
+    strictDeps = true;
+    __structuredAttrs = true;
+
     meta = {
       description = "Unicode and globalization support library";
       homepage = "https://icu.unicode.org/";
