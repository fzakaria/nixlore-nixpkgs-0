From: "benthecarman" <benthecarman@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lightning-pool: 0.6.4-beta -> 0.7.0-beta
Date: Tue, 18 Aug 2026 20:26:37 +0000
Message-ID: <554050.patch.691ecef35a82@nixpkgs.nixlore.dev>
In-Reply-To: <554050@nixpkgs.nixlore.dev>
References: <554050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554050/commits/691ecef35a822800ab5ba45b60bc6a933126879d
X-GitHub-Login: benthecarman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lightning-pool/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/lightning-pool/package.nix b/pkgs/by-name/li/lightning-pool/package.nix
index 3bb29b5425e4..a4c99c2fd366 100644
--- a/pkgs/by-name/li/lightning-pool/package.nix
+++ b/pkgs/by-name/li/lightning-pool/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "lightning-pool";
-  version = "0.6.4-beta";
+  version = "0.7.0-beta";
 
   src = fetchFromGitHub {
     owner = "lightninglabs";
     repo = "pool";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-lSc/zOZ5VpmaZ7jrlGvSaczrgOtAMS9tDUxcMoFdBmQ=";
+    hash = "sha256-jhHshr8THkact/xTVPoD5GyDxj+Cot7fFU8riPMSsYg=";
   };
 
-  vendorHash = "sha256-DD27zUW524qe9yLaVPEzw/c4sSzlH89HMw0PdtNYEhg=";
+  vendorHash = "sha256-zl6KwVWwk6uFPqMEd7e0pw3TbtP8IEwTaVJZd59dHTA=";
 
   subPackages = [
     "cmd/pool"
