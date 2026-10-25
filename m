From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] pingtunnel: adjust ldflags
Date: Sun, 25 Oct 2026 06:48:32 +0000
Message-ID: <578646.patch.2439881c1312@nixpkgs.nixlore.dev>
In-Reply-To: <578646@nixpkgs.nixlore.dev>
References: <578646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578646/commits/2439881c13120a2154bb482f1e7d0431d5383f72
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pingtunnel/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/pi/pingtunnel/package.nix b/pkgs/by-name/pi/pingtunnel/package.nix
index beb88ffaef5d..29045bfc10b7 100644
--- a/pkgs/by-name/pi/pingtunnel/package.nix
+++ b/pkgs/by-name/pi/pingtunnel/package.nix
@@ -17,10 +17,7 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-XC55zV7HTro9kJummsuEbMzFwyV/udbgVCQGa3A9ILU=";
 
-  ldflags = [
-    "-s"
-    "-w"
-  ];
+  ldflags = [ "-s" ];
 
   postInstall = ''
     mv $out/bin/cmd $out/bin/pingtunnel
