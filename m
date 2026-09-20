From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] proxytunnel: fix homepage
Date: Sun, 20 Sep 2026 03:09:11 +0000
Message-ID: <565116.patch.18b928deaff1@nixpkgs.nixlore.dev>
In-Reply-To: <565116@nixpkgs.nixlore.dev>
References: <565116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565116/commits/18b928deaff143d09eedb046a75720955798b658
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proxytunnel/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/proxytunnel/package.nix b/pkgs/by-name/pr/proxytunnel/package.nix
index 6a556f1ed14e..e392c8051ab9 100644
--- a/pkgs/by-name/pr/proxytunnel/package.nix
+++ b/pkgs/by-name/pr/proxytunnel/package.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     mainProgram = "proxytunnel";
-    homepage = "http://proxytunnel.sf.net/";
+    homepage = "https://proxytunnel.sourceforge.io";
     description = "Stealth tunneling through HTTP(S) proxies";
     platforms = lib.platforms.unix;
     license = lib.licenses.gpl2Only;
