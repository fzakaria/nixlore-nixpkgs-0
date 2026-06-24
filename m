From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] arpa2-leaf: 0.2 -> 0.3
Date: Wed, 24 Jun 2026 19:15:16 +0000
Message-ID: <535045.patch.d789e730788f@nixpkgs.nixlore.dev>
In-Reply-To: <535045@nixpkgs.nixlore.dev>
References: <535045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535045/commits/d789e730788f91e3749a3eaf3db62a52a4b7ba70
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arpa2-leaf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/arpa2-leaf/package.nix b/pkgs/by-name/ar/arpa2-leaf/package.nix
index 3881c6094014..b0f34df9476b 100644
--- a/pkgs/by-name/ar/arpa2-leaf/package.nix
+++ b/pkgs/by-name/ar/arpa2-leaf/package.nix
@@ -14,13 +14,13 @@
 stdenv.mkDerivation (finalAttrs: {
   # leaf is already used
   pname = "arpa2-leaf";
-  version = "0.2";
+  version = "0.3";
 
   src = fetchFromGitLab {
     owner = "arpa2";
     repo = "leaf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-s52gtxM+BmG7oVrB5F0ORjkb4F3fWONiOxIWdDn2P5k=";
+    hash = "sha256-I2fJ3QkVFRRk9VVSQd0UKl01NDTYo9UGVhrL/mdy0vE=";
   };
 
   strictDeps = true;
