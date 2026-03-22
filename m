From: "Siphcy" <boxpinton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] calcli: modified maintainers tab
Date: Sun, 22 Mar 2026 09:16:01 +0000
Message-ID: <502147.patch.3c722a2bb7bf@nixpkgs.nixlore.dev>
In-Reply-To: <502147@nixpkgs.nixlore.dev>
References: <502147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502147/commits/3c722a2bb7bff1cf4d47a003f33dcae1c36153be
X-GitHub-Login: Siphcy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calcli/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/calcli/package.nix b/pkgs/by-name/ca/calcli/package.nix
index 75f3a2e29686..92db4773a61b 100644
--- a/pkgs/by-name/ca/calcli/package.nix
+++ b/pkgs/by-name/ca/calcli/package.nix
@@ -23,8 +23,6 @@ rustPlatform.buildRustPackage rec {
     license = licenses.mit;
     mainProgram = "calcli";
     platforms = platforms.all;
-    maintainers = with lib.maintainers; [
-      Siphcy
-    ];
+    maintainers = with lib.maintainers; [ ];
   };
 }
