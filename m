From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snpguest: 0.10.0 -> 0.11.0
Date: Mon, 02 Nov 2026 16:04:44 +0000
Message-ID: <582295.patch.b9369d6b64a6@nixpkgs.nixlore.dev>
In-Reply-To: <582295@nixpkgs.nixlore.dev>
References: <582295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582295/commits/b9369d6b64a67ed52765decddecd25290ae85adf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snpguest/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sn/snpguest/package.nix b/pkgs/by-name/sn/snpguest/package.nix
index d72b79737924..966d971e18a9 100644
--- a/pkgs/by-name/sn/snpguest/package.nix
+++ b/pkgs/by-name/sn/snpguest/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "snpguest";
-  version = "0.10.0";
+  version = "0.11.0";
 
   src = fetchFromGitHub {
     owner = "virtee";
     repo = "snpguest";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-311divpV+c/3/7pP9R7wr+dKabVb1zu4QWDEPGHKZrE=";
+    hash = "sha256-CHRriFuQEdLFWt01olylc4rakws9i4o42vvaLoQLaCQ=";
   };
 
-  cargoHash = "sha256-Vzb7gIKvEF0a3a/0O+osawigrRF5+QXkKxV75+FX1hE=";
+  cargoHash = "sha256-2PYyR66q4cdeM6bQ5wcX7dYMseumW/Z+5DyJNNuDxFA=";
 
   nativeBuildInputs = [ pkg-config ];
 
