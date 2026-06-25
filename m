From: "That1LinuxGuy" <mcallen71398@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] newelle: add michaelAllen as maintainer
Date: Thu, 25 Jun 2026 04:17:12 +0000
Message-ID: <535135.patch.9dc02ded9950@nixpkgs.nixlore.dev>
In-Reply-To: <535135@nixpkgs.nixlore.dev>
References: <535135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535135/commits/9dc02ded9950f26f01aca93ced914c8052c1bb77
X-GitHub-Login: That1LinuxGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/newelle/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/newelle/package.nix b/pkgs/by-name/ne/newelle/package.nix
index cb118e03f15f..a63aee43c276 100644
--- a/pkgs/by-name/ne/newelle/package.nix
+++ b/pkgs/by-name/ne/newelle/package.nix
@@ -104,6 +104,8 @@ python3Packages.buildPythonApplication {
     mainProgram = "newelle";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [
+      michaelAllen
+    ];
   };
 }
