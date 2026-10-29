From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hail: 0.4.0 -> 0.5.0
Date: Thu, 29 Oct 2026 14:19:52 +0000
Message-ID: <580521.patch.ce4d1a41229d@nixpkgs.nixlore.dev>
In-Reply-To: <580521@nixpkgs.nixlore.dev>
References: <580521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580521/commits/ce4d1a41229df3285e1a5395f11a57d02341e9e5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hail/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ha/hail/package.nix b/pkgs/by-name/ha/hail/package.nix
index c386646acc34..80a19d41ed60 100644
--- a/pkgs/by-name/ha/hail/package.nix
+++ b/pkgs/by-name/ha/hail/package.nix
@@ -15,16 +15,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hail";
-  version = "0.4.0";
+  version = "0.5.0";
 
   src = fetchFromCodeberg {
     owner = "periwinkle";
     repo = "hail";
     tag = finalAttrs.version;
-    hash = "sha256-pPhbeZKNH5iKv4y34zKRmDIwLhmogaHIJJ00sZvHzHs=";
+    hash = "sha256-yfPw98Bj108BNhR7ObrlAKsh2v+mViojuEuDLlyBDUE=";
   };
 
-  cargoHash = "sha256-TlxNHIpweWqRtoCblwUBS3RJM7vItORV8uYr4T3U37k=";
+  cargoHash = "sha256-4nHOyQ2hEhwf4iSDuHjRawYDfv3b0a508IFcq6JUN8M=";
 
   nativeBuildInputs = [ pkg-config ];
 
