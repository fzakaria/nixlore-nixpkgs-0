From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/27] karlender: prepare for structuredAttrs
Date: Fri, 19 Dec 2025 15:54:47 +0000
Message-ID: <472429.patch.f08f08b1bae2@nixpkgs.nixlore.dev>
In-Reply-To: <472429@nixpkgs.nixlore.dev>
References: <472429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472429/commits/f08f08b1bae2ab695198cd0ab1f25e8f38eced2e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/karlender/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ka/karlender/package.nix b/pkgs/by-name/ka/karlender/package.nix
index 09a183858dd2..072a5d8fa82b 100644
--- a/pkgs/by-name/ka/karlender/package.nix
+++ b/pkgs/by-name/ka/karlender/package.nix
@@ -40,7 +40,7 @@ rustPlatform.buildRustPackage rec {
   ];
 
   checkFlags = [
-    "--skip domain::time::tests::test_get_correct_offset_for_dst" # Need time
+    "--skip=domain::time::tests::test_get_correct_offset_for_dst" # Need time
   ];
 
   preBuild = ''
