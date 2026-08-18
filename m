From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cocom: 1.2.0 -> 2.1.0
Date: Tue, 18 Aug 2026 09:22:28 +0000
Message-ID: <553846.patch.f27ea94b500f@nixpkgs.nixlore.dev>
In-Reply-To: <553846@nixpkgs.nixlore.dev>
References: <553846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553846/commits/f27ea94b500f7892bb95f8a6d4182125cbd3617c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cocom/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/cocom/package.nix b/pkgs/by-name/co/cocom/package.nix
index 850c1de45cb2..26e838998ca8 100644
--- a/pkgs/by-name/co/cocom/package.nix
+++ b/pkgs/by-name/co/cocom/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cocom";
-  version = "1.2.0";
+  version = "2.1.0";
 
   src = fetchFromGitHub {
     owner = "LamdaLamdaLamda";
     repo = "cocom";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-cupe6O/b1aXpve84sv8pW7hrJKMUfWcieM6LwsoRj5o=";
+    sha256 = "sha256-Kdkpal+jPudmkzNM1dVa5L89YZ61Us17sEk9Iwb2sNk=";
   };
 
-  cargoHash = "sha256-ekgdz95JdWYBUU3pRoCFT7QuagXHEjl5rLoW8CrLVdw=";
+  cargoHash = "sha256-SwrweqDUPQVhqSZxkwvu+fPUka9/5KG8cy1YeG1Nm4o=";
 
   # Tests require network access
   doCheck = false;
