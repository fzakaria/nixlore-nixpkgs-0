From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] ntpstat: fix meta.mainProgram
Date: Fri, 04 Sep 2026 05:53:51 +0000
Message-ID: <559749.patch.206b2d33b211@nixpkgs.nixlore.dev>
In-Reply-To: <559749@nixpkgs.nixlore.dev>
References: <559749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559749/commits/206b2d33b21156d32a88008b4443172684620f98
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nt/ntpstat/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/nt/ntpstat/package.nix b/pkgs/by-name/nt/ntpstat/package.nix
index 7293cf6925fa..305c79fbc0d6 100644
--- a/pkgs/by-name/nt/ntpstat/package.nix
+++ b/pkgs/by-name/nt/ntpstat/package.nix
@@ -25,7 +25,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     description = "Print the ntpd or chronyd synchronisation status";
     homepage = "https://github.com/mlichvar/ntpstat";
     license = lib.licenses.mit;
-    mainProgram = "nptstat";
+    mainProgram = "ntpstat";
     maintainers = with lib.maintainers; [ hzeller ];
     platforms = lib.platforms.all;
   };
