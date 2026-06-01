From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-car: 2.16.0 -> 2.17.0
Date: Mon, 01 Jun 2026 15:35:42 +0000
Message-ID: <526753.patch.09032360da78@nixpkgs.nixlore.dev>
In-Reply-To: <526753@nixpkgs.nixlore.dev>
References: <526753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526753/commits/09032360da78f3815d228fbe8b0913ab07e7390d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-car/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/go-car/package.nix b/pkgs/by-name/go/go-car/package.nix
index e53a218e8441..ba009f93d194 100644
--- a/pkgs/by-name/go/go-car/package.nix
+++ b/pkgs/by-name/go/go-car/package.nix
@@ -7,19 +7,19 @@
 
 buildGoModule (finalAttrs: {
   pname = "go-car";
-  version = "2.16.0";
+  version = "2.17.0";
 
   src = fetchFromGitHub {
     owner = "ipld";
     repo = "go-car";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ams0SK9Dz9McW3GLwyndCrRluvaaJiychbZX1pSW3Nw=";
+    hash = "sha256-votPngF8qpX/6vZcsmDM/I5Vb3wASvuKduBjJi0eQ2w=";
   };
 
   modRoot = "cmd";
   subPackages = [ "car" ];
 
-  vendorHash = "sha256-ZbMhX4H1rHdkdK6YIGDmSzro9q9PmkYvx9UhBaJ/i4M=";
+  vendorHash = "sha256-uzzSw51FoAdHPqqoMY2C/zx1nHbbii6izzTjguYYghs=";
 
   buildInputs = [ libpcap ];
 
