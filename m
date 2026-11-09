From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gogup: 1.10.3 -> 1.10.4
Date: Mon, 09 Nov 2026 07:48:47 +0000
Message-ID: <585304.patch.40a15dbd2d22@nixpkgs.nixlore.dev>
In-Reply-To: <585304@nixpkgs.nixlore.dev>
References: <585304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585304/commits/40a15dbd2d220fe16c0387d94a44a2345a7a7463
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gogup/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gogup/package.nix b/pkgs/by-name/go/gogup/package.nix
index 1730ec3a4af9..753fb9e1aad3 100644
--- a/pkgs/by-name/go/gogup/package.nix
+++ b/pkgs/by-name/go/gogup/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "gogup";
-  version = "1.10.3";
+  version = "1.10.4";
 
   src = fetchFromGitHub {
     owner = "nao1215";
     repo = "gup";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-R6XP1M1GBZD/wOJ7+oIXDveDRseIPXGv6gYU+lc04gA=";
+    hash = "sha256-d9AKmx5ZWPuET/IDkjlTOvWWRN3mN3vu1NW9j2bvGNE=";
   };
 
-  vendorHash = "sha256-8Y/XBNfo/XgKXrBmOK1+yydTMbdbtUzD1toubS9xC6Q=";
+  vendorHash = "sha256-HBTdxXyyvE0f9xx7V+v0HH7WMBnY8lB9PVrHUOxoPx0=";
   doCheck = false;
 
   ldflags = [
