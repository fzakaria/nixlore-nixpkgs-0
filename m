From: "Boris Nagaev" <bnagaev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lightning-loop: 0.35.3-beta -> 0.35.4-beta
Date: Thu, 12 Nov 2026 05:37:42 +0000
Message-ID: <587034.patch.e8134d45ca2c@nixpkgs.nixlore.dev>
In-Reply-To: <587034@nixpkgs.nixlore.dev>
References: <587034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587034/commits/e8134d45ca2c0640695ef6738dd87dfc0cff8566
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lightning-loop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/lightning-loop/package.nix b/pkgs/by-name/li/lightning-loop/package.nix
index 162960f9dc6d..765932f7d312 100644
--- a/pkgs/by-name/li/lightning-loop/package.nix
+++ b/pkgs/by-name/li/lightning-loop/package.nix
@@ -7,13 +7,13 @@
 
 buildGo127Module (finalAttrs: {
   pname = "lightning-loop";
-  version = "0.35.3-beta";
+  version = "0.35.4-beta";
 
   src = fetchFromGitHub {
     owner = "lightninglabs";
     repo = "loop";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-SknhwI1WtdN8RWST+d7CLDwVorevqAqvFjeIvh+Os1I=";
+    hash = "sha256-cin+0XGYkQxqXKn+vDb6SNz2NWs3MSuOPZz8oXN7uqw=";
   };
 
   vendorHash = "sha256-22jb50m0DDaXFkUSrbx+mv6SCAm3BWSp4/xhX0B57CM=";
