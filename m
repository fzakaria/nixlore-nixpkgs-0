From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] risor: 2.1.0 -> 2.2.0
Date: Tue, 18 Aug 2026 02:51:01 +0000
Message-ID: <553785.patch.820a15facdae@nixpkgs.nixlore.dev>
In-Reply-To: <553785@nixpkgs.nixlore.dev>
References: <553785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553785/commits/820a15facdaec9fef38f9d962acede1377b05662
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/risor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ri/risor/package.nix b/pkgs/by-name/ri/risor/package.nix
index 3f3399ec2757..b33b37910a4f 100644
--- a/pkgs/by-name/ri/risor/package.nix
+++ b/pkgs/by-name/ri/risor/package.nix
@@ -8,17 +8,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "risor";
-  version = "2.1.0";
+  version = "2.2.0";
 
   src = fetchFromGitHub {
     owner = "deepnoodle-ai";
     repo = "risor";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-SXUaSJmtWul4LYRdoxv4lXBB4HHp62xrWbEchI691YY=";
+    hash = "sha256-NAvC0LV+15NUSHTUpPGa45YjMtktOcdS5iC43BHCjDE=";
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-WUvCzdDSsCan4K568k53oveYIzFQCxFi2B9gQEaeFEM=";
+  vendorHash = "sha256-bBudCrm8fwWYUwBrWNE3zvdBlsvXjV+dIb3nZWHl5Mo=";
 
   subPackages = [
     "cmd/risor"
