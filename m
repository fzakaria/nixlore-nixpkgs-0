From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] assh: 2.17.3 -> 2.17.4
Date: Fri, 27 Nov 2026 00:10:04 +0000
Message-ID: <593915.patch.06e9f94faa6c@nixpkgs.nixlore.dev>
In-Reply-To: <593915@nixpkgs.nixlore.dev>
References: <593915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593915/commits/06e9f94faa6c5f69b8fd890777a3b77c2562fcbe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/assh/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/as/assh/package.nix b/pkgs/by-name/as/assh/package.nix
index a804519bfee9..06dac82ca423 100644
--- a/pkgs/by-name/as/assh/package.nix
+++ b/pkgs/by-name/as/assh/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "assh";
-  version = "2.17.3";
+  version = "2.17.4";
 
   src = fetchFromGitHub {
     repo = "assh";
     owner = "moul";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CH6QM/dy5fKo7Tq2ekrc06iqjJDZl8JHMG7jalho7BI=";
+    hash = "sha256-zX+jHq+xb8Y3lteq0mUm4kkbjq2e3NYW3YC3WOwQJNA=";
   };
 
-  vendorHash = "sha256-ENCJNgMLTZDlKL0DIt48F1G8TYo2blPdsFH6v8dNC8w=";
+  vendorHash = "sha256-DeF1Gb/x8RfQDGEvFkf5w/zOyTypWslKioMAYyMNxx0=";
 
   ldflags = [
     "-s"
