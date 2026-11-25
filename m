From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wappalyzergo: 0.3.9 -> 0.3.11
Date: Wed, 25 Nov 2026 09:08:29 +0000
Message-ID: <592945.patch.022d10c62c9b@nixpkgs.nixlore.dev>
In-Reply-To: <592945@nixpkgs.nixlore.dev>
References: <592945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592945/commits/022d10c62c9b34423868848d5c08ed8a68f91386
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wappalyzergo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/wappalyzergo/package.nix b/pkgs/by-name/wa/wappalyzergo/package.nix
index 69193631ceff..dff14ac75709 100644
--- a/pkgs/by-name/wa/wappalyzergo/package.nix
+++ b/pkgs/by-name/wa/wappalyzergo/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "wappalyzergo";
-  version = "0.3.9";
+  version = "0.3.11";
 
   src = fetchFromGitHub {
     owner = "projectdiscovery";
     repo = "wappalyzergo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-E+btM84irya0qzEP42IVjSd9bBtp2HX07m4QWDJBhYk=";
+    hash = "sha256-pg1m9mcx/BpUh3HQhO5ZjneTVPGFEhN3Qpqz5HA82PI=";
   };
 
-  vendorHash = "sha256-96se+0ZLIcX5o3TrMMCospbX7WIafxGskMKEQW791Bo=";
+  vendorHash = "sha256-gL98jxXRPMmyx6LrI2Z4pNMRAh4iEDBXg4I1661enR4=";
 
   ldflags = [ "-s" ];
 
