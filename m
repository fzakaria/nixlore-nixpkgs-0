From: "Summer Tea" <zestypurple@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] rust-script: add acuteaangle as maintainer
Date: Tue, 09 Dec 2025 23:23:29 +0000
Message-ID: <469442.patch.e8ce7a1497ca@nixpkgs.nixlore.dev>
In-Reply-To: <469442@nixpkgs.nixlore.dev>
References: <469442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469442/commits/e8ce7a1497ca292766fd0fd286160fb8bb3240ff
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rust-script/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ru/rust-script/package.nix b/pkgs/by-name/ru/rust-script/package.nix
index d08252c4e1fc..8b9209ad366c 100644
--- a/pkgs/by-name/ru/rust-script/package.nix
+++ b/pkgs/by-name/ru/rust-script/package.nix
@@ -29,6 +29,8 @@ rustPlatform.buildRustPackage rec {
       mit # or
       asl20
     ];
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [
+      acuteaangle
+    ];
   };
 }
