From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] krankerl: 0.14.1 -> 0.14.3
Date: Sun, 15 Nov 2026 19:03:33 +0000
Message-ID: <588705.patch.bdea764b4455@nixpkgs.nixlore.dev>
In-Reply-To: <588705@nixpkgs.nixlore.dev>
References: <588705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588705/commits/bdea764b445563041004118e3898ab9dcef265e3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kr/krankerl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/kr/krankerl/package.nix b/pkgs/by-name/kr/krankerl/package.nix
index 1fec831f2859..2b8dbc18ac45 100644
--- a/pkgs/by-name/kr/krankerl/package.nix
+++ b/pkgs/by-name/kr/krankerl/package.nix
@@ -13,16 +13,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "krankerl";
-  version = "0.14.1";
+  version = "0.14.3";
 
   src = fetchFromGitHub {
     owner = "ChristophWurst";
     repo = "krankerl";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-jQe4rDhRQdTILjbgMN1Fa3O2OCJxJOr8nmKDeI1AFos=";
+    sha256 = "sha256-Ms3i8b2y3tnQUGrjZpnifB5e8JP3vQC+IicwZ67pIJY=";
   };
 
-  cargoHash = "sha256-lfW28vMxhnf6R1y82itf9dUTAtelH39Am3JYL/YlQNo=";
+  cargoHash = "sha256-c6/0l2aik7MKOfqhwk1Tp6jTZST7vjG6gNM03DP/nGg=";
 
   nativeBuildInputs = [
     pkg-config
