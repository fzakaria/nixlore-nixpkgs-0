From: "Boris Nagaev" <bnagaev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lightning-loop: 0.35.2 -> 0.35.3
Date: Thu, 05 Nov 2026 19:50:37 +0000
Message-ID: <583761.patch.7fa70be77e42@nixpkgs.nixlore.dev>
In-Reply-To: <583761@nixpkgs.nixlore.dev>
References: <583761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583761/commits/7fa70be77e426df92879d84ac17b954706f87ac8
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lightning-loop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/lightning-loop/package.nix b/pkgs/by-name/li/lightning-loop/package.nix
index 0a8de53b4a7d..162960f9dc6d 100644
--- a/pkgs/by-name/li/lightning-loop/package.nix
+++ b/pkgs/by-name/li/lightning-loop/package.nix
@@ -7,16 +7,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "lightning-loop";
-  version = "0.35.2-beta";
+  version = "0.35.3-beta";
 
   src = fetchFromGitHub {
     owner = "lightninglabs";
     repo = "loop";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-R/h7ppPcwMyk5j2z74tiXVpvxgNKuttWK5D97aViY1U=";
+    hash = "sha256-SknhwI1WtdN8RWST+d7CLDwVorevqAqvFjeIvh+Os1I=";
   };
 
-  vendorHash = "sha256-LoOSrpkoJpsD9llyM7ItflGJJqMqCHuM09E1nuKvHyw=";
+  vendorHash = "sha256-22jb50m0DDaXFkUSrbx+mv6SCAm3BWSp4/xhX0B57CM=";
 
   subPackages = [
     "cmd/loop"
