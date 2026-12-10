From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.wikidiff2: 1.14.2 -> 1.14.3
Date: Thu, 10 Dec 2026 13:58:33 +0000
Message-ID: <600357.patch.44df39ddd48d@nixpkgs.nixlore.dev>
In-Reply-To: <600357@nixpkgs.nixlore.dev>
References: <600357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600357/commits/44df39ddd48d219c3e1f572ca6449a055c95fbae
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/wikidiff2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/wikidiff2/default.nix b/pkgs/development/php-packages/wikidiff2/default.nix
index 893ffa0af67c..ab5ec4e71ba2 100644
--- a/pkgs/development/php-packages/wikidiff2/default.nix
+++ b/pkgs/development/php-packages/wikidiff2/default.nix
@@ -9,13 +9,13 @@
 
 buildPecl (finalAttrs: {
   pname = "wikidiff2";
-  version = "1.14.2";
+  version = "1.14.3";
 
   src = fetchFromGitHub {
     owner = "wikimedia";
     repo = "mediawiki-php-wikidiff2";
     tag = finalAttrs.version;
-    hash = "sha256-rBVwqeNioLXOd6Tr2I/Jw8phL7nYsWseYwk+lZDH2tw=";
+    hash = "sha256-/aZHLbTclFZ9uAzDh262nNDrivGSsA9qI1NrUGB34Qw=";
   };
 
   nativeBuildInputs = [ pkg-config ];
