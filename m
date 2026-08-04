From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] nixos/tests/quake3: add maintainer onny
Date: Tue, 04 Aug 2026 06:59:43 +0000
Message-ID: <549043.patch.0f4507245b32@nixpkgs.nixlore.dev>
In-Reply-To: <549043@nixpkgs.nixlore.dev>
References: <549043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549043/commits/0f4507245b3224929ee918acd476da7fdd52c155
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/quake3.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/quake3.nix b/nixos/tests/quake3.nix
index be23d296e535..30fed3d5a380 100644
--- a/nixos/tests/quake3.nix
+++ b/nixos/tests/quake3.nix
@@ -38,7 +38,7 @@ let
 in
 {
   name = "quake3";
-  meta.maintainers = [ ];
+  meta.maintainers = [ lib.maintainers.onny ];
 
   # TODO: lcov doesn't work atm
   #makeCoverageReport = true;
