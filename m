From: "ash" <x-hv2j5m@keysmash.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eiciel: remove keysmashes from maintainers
Date: Sun, 31 Aug 2025 22:43:57 +0000
Message-ID: <439018.patch.28e800900019@nixpkgs.nixlore.dev>
In-Reply-To: <439018@nixpkgs.nixlore.dev>
References: <439018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439018/commits/28e800900019a635a613386dbb151300f7679210
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ei/eiciel/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ei/eiciel/package.nix b/pkgs/by-name/ei/eiciel/package.nix
index a35166ebd824..2665614369a4 100644
--- a/pkgs/by-name/ei/eiciel/package.nix
+++ b/pkgs/by-name/ei/eiciel/package.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
     description = "Graphical editor for ACLs and extended attributes";
     homepage = "https://rofi.roger-ferrer.org/eiciel/";
     license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ keysmashes ];
+    maintainers = with maintainers; [ ];
     platforms = platforms.linux;
     mainProgram = "eiciel";
   };
