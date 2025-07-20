From: "rein" <manavrj.07@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openems: fix homepage
Date: Sun, 20 Jul 2025 17:40:32 +0000
Message-ID: <426979.patch.33e4e9f88174@nixpkgs.nixlore.dev>
In-Reply-To: <426979@nixpkgs.nixlore.dev>
References: <426979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426979/commits/33e4e9f88174e43979bf43e3334358f9db4620ef
X-GitHub-Login: qxrein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/electronics/openems/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/electronics/openems/default.nix b/pkgs/applications/science/electronics/openems/default.nix
index 77998781a55b..05178d6897a6 100644
--- a/pkgs/applications/science/electronics/openems/default.nix
+++ b/pkgs/applications/science/electronics/openems/default.nix
@@ -60,7 +60,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Open Source Electromagnetic Field Solver";
-    homepage = "http://openems.de/index.php/Main_Page.html";
+    homepage = "https://wiki.openems.de/index.php/Main_Page.html";
     license = licenses.gpl3;
     maintainers = with maintainers; [ matthuszagh ];
     platforms = platforms.linux;
