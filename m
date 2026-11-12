From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] k6: 2.3.0 -> 2.4.0
Date: Thu, 12 Nov 2026 19:50:24 +0000
Message-ID: <587336.patch.67d5fe9337ae@nixpkgs.nixlore.dev>
In-Reply-To: <587336@nixpkgs.nixlore.dev>
References: <587336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587336/commits/67d5fe9337ae9db30e373151827b859f7e6336a5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/k6/k6/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/k6/k6/package.nix b/pkgs/by-name/k6/k6/package.nix
index 5abddbc568f6..7f5b1a39782d 100644
--- a/pkgs/by-name/k6/k6/package.nix
+++ b/pkgs/by-name/k6/k6/package.nix
@@ -9,13 +9,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "k6";
-  version = "2.3.0";
+  version = "2.4.0";
 
   src = fetchFromGitHub {
     owner = "grafana";
     repo = "k6";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aPys0ZuVujPui2MClZzN/Nr2rQMYKzvl+DyRBvataSM=";
+    hash = "sha256-sDlZ/lUEVxc34NiPiBt5JfSn76rggFT4wl2YMJEY7mw=";
   };
 
   subPackages = [ "./" ];
