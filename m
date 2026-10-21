From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-blackbox-exporter: 0.29.0 -> 0.29.1
Date: Wed, 21 Oct 2026 19:40:23 +0000
Message-ID: <576970.patch.44ff4b248769@nixpkgs.nixlore.dev>
In-Reply-To: <576970@nixpkgs.nixlore.dev>
References: <576970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576970/commits/44ff4b2487693e5e848573ea88316580792e6c02
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-blackbox-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-blackbox-exporter/package.nix b/pkgs/by-name/pr/prometheus-blackbox-exporter/package.nix
index 4856deb44b3e..9ce1401a5885 100644
--- a/pkgs/by-name/pr/prometheus-blackbox-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-blackbox-exporter/package.nix
@@ -7,17 +7,17 @@
 
 buildGoModule rec {
   pname = "blackbox_exporter";
-  version = "0.29.0";
+  version = "0.29.1";
   rev = "v${version}";
 
   src = fetchFromGitHub {
     inherit rev;
     owner = "prometheus";
     repo = "blackbox_exporter";
-    sha256 = "sha256-5F7jzFzQWQH6xhrjG2wwQ4QB0/vXl96RddrTaYIsaZg=";
+    sha256 = "sha256-LbS7lL6GLZuHDtYZspdeIJp/xuZb/RCHpVOyPpb43s4=";
   };
 
-  vendorHash = "sha256-4K4TXylVNk1d/E+jhAU+dm2GbF4Xl9h3nrFtTRf+siY=";
+  vendorHash = "sha256-R0VbqZ13T+tpH9dRpMoYW7aRg08casYIZeNDdBZvoyc=";
 
   # dns-lookup is performed for the tests
   doCheck = false;
