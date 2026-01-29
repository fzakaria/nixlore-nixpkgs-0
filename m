From: "claymorwan" <claymorwan@fembois.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] joycond: added claymorwan as maintainer
Date: Thu, 29 Jan 2026 23:16:15 +0000
Message-ID: <485170.patch.1667f185f1d5@nixpkgs.nixlore.dev>
In-Reply-To: <485170@nixpkgs.nixlore.dev>
References: <485170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485170/commits/1667f185f1d566dc4ebd58e892fa99f77448f140
X-GitHub-Login: claymorwan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/joycond/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/jo/joycond/package.nix b/pkgs/by-name/jo/joycond/package.nix
index dc09c32a8c59..b91a66b73a3b 100644
--- a/pkgs/by-name/jo/joycond/package.nix
+++ b/pkgs/by-name/jo/joycond/package.nix
@@ -57,7 +57,7 @@ stdenv.mkDerivation {
     description = "Userspace daemon to combine joy-cons from the hid-nintendo kernel driver";
     mainProgram = "joycond";
     license = lib.licenses.gpl3Only;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ claymorwan ];
     platforms = lib.platforms.linux;
   };
 }
