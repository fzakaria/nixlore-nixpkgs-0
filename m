From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aocl-utils: 5.3.2 -> 6.0.0
Date: Wed, 11 Nov 2026 16:16:03 +0000
Message-ID: <586791.patch.3c20c8413daf@nixpkgs.nixlore.dev>
In-Reply-To: <586791@nixpkgs.nixlore.dev>
References: <586791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586791/commits/3c20c8413daf0558f1ca744c6da7403d6054c7bf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ao/aocl-utils/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ao/aocl-utils/package.nix b/pkgs/by-name/ao/aocl-utils/package.nix
index cded31df5db7..4e496b2f9bfe 100644
--- a/pkgs/by-name/ao/aocl-utils/package.nix
+++ b/pkgs/by-name/ao/aocl-utils/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "aocl-utils";
-  version = "5.3.2";
+  version = "6.0.0";
 
   src = fetchFromGitHub {
     owner = "amd";
     repo = "aocl-utils";
     tag = finalAttrs.version;
-    hash = "sha256-VbkAhcivyDgAAo91g1UwvQZ3gRy3JFooB9YIAlUtYBc=";
+    hash = "sha256-N9WyKgM6GQqBP61osPrPxxvkB2H27xTEa9wuyX1UJUs=";
   };
 
   patches = [ ./pkg-config.patch ];
