From: "Siphcy" <boxpinton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fixed package.nix maintainers
Date: Sun, 22 Mar 2026 09:16:00 +0000
Message-ID: <502147.patch.56d3026c35ae@nixpkgs.nixlore.dev>
In-Reply-To: <502147@nixpkgs.nixlore.dev>
References: <502147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502147/commits/56d3026c35ae3d944ad127e133fa2de3bb23054e
X-GitHub-Login: Siphcy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calcli/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/calcli/package.nix b/pkgs/by-name/ca/calcli/package.nix
index 6fe0cd4e807a..75f3a2e29686 100644
--- a/pkgs/by-name/ca/calcli/package.nix
+++ b/pkgs/by-name/ca/calcli/package.nix
@@ -21,8 +21,10 @@ rustPlatform.buildRustPackage rec {
     description = "A lightweight TUI scientific calculator with Vi-style keybindings";
     homepage = "https://github.com/Siphcy/calcli";
     license = licenses.mit;
-    maintainers = [ Siphcy ];
     mainProgram = "calcli";
     platforms = platforms.all;
+    maintainers = with lib.maintainers; [
+      Siphcy
+    ];
   };
 }
