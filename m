From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] espup: 0.17.1 -> 0.18.0
Date: Thu, 08 Oct 2026 20:13:21 +0000
Message-ID: <571854.patch.6d00df9a0659@nixpkgs.nixlore.dev>
In-Reply-To: <571854@nixpkgs.nixlore.dev>
References: <571854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571854/commits/6d00df9a0659946d0637b08f6fd6ae423cda6505
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/es/espup/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/es/espup/package.nix b/pkgs/by-name/es/espup/package.nix
index c2c904e4b147..cccb3aa21313 100644
--- a/pkgs/by-name/es/espup/package.nix
+++ b/pkgs/by-name/es/espup/package.nix
@@ -16,16 +16,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "espup";
-  version = "0.17.1";
+  version = "0.18.0";
 
   src = fetchFromGitHub {
     owner = "esp-rs";
     repo = "espup";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Qpn50VbcIibe0B1N5GU2AOFLt3NWjxEVimCrhhdY6EU=";
+    hash = "sha256-1u7gayph6PTvm3FE1XXIsTGzS5P/39h+mVxPlkN7IQs=";
   };
 
-  cargoHash = "sha256-Apvy+jPA7xyw43Q2RSVc65TNHQMGcCz/I/qadiJkBss=";
+  cargoHash = "sha256-SlCdCio76Ahyh5HkGAUc10hkWzt3efhNpOIYfFJ/tEM=";
 
   nativeBuildInputs = [
     pkg-config
