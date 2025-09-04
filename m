From: "SchweGELBin" <abramjannikmichael06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] rofi: add SchweGELBin as maintainer
Date: Thu, 04 Sep 2025 15:09:14 +0000
Message-ID: <440189.patch.8e403558be2b@nixpkgs.nixlore.dev>
In-Reply-To: <440189@nixpkgs.nixlore.dev>
References: <440189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440189/commits/8e403558be2bca5123e520f722aa8deb279d15b8
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/rofi/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/rofi/default.nix b/pkgs/applications/misc/rofi/default.nix
index d6d0d0f4ecd9..87f74bd6075c 100644
--- a/pkgs/applications/misc/rofi/default.nix
+++ b/pkgs/applications/misc/rofi/default.nix
@@ -99,7 +99,10 @@ stdenv.mkDerivation rec {
     description = "Window switcher, run dialog and dmenu replacement";
     homepage = "https://github.com/davatorium/rofi";
     license = licenses.mit;
-    maintainers = with maintainers; [ bew ];
+    maintainers = with maintainers; [
+      bew
+      SchweGELBin
+    ];
     platforms = with platforms; linux;
     mainProgram = "rofi";
   };
