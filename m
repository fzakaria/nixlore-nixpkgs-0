From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-passbolt-cli: 0.5.2 -> 0.5.3
Date: Wed, 18 Nov 2026 11:20:44 +0000
Message-ID: <589888.patch.843693d82df6@nixpkgs.nixlore.dev>
In-Reply-To: <589888@nixpkgs.nixlore.dev>
References: <589888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589888/commits/843693d82df662d72a26bf4b74ac9cc8056f5a5b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-passbolt-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/go-passbolt-cli/package.nix b/pkgs/by-name/go/go-passbolt-cli/package.nix
index 607a00f4c038..7309d04bc5b3 100644
--- a/pkgs/by-name/go/go-passbolt-cli/package.nix
+++ b/pkgs/by-name/go/go-passbolt-cli/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "go-passbolt-cli";
-  version = "0.5.2";
+  version = "0.5.3";
 
   src = fetchFromGitHub {
     owner = "passbolt";
     repo = "go-passbolt-cli";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-lfqULGYIr8b/UCvoOITg7Zrp8ZvftzO6NaHz74eWbA8=";
+    hash = "sha256-jyD1qt17INgcOMSF59pOpC2CC0NH1Y1pDUcgsebZcXk=";
   };
 
-  vendorHash = "sha256-GzbClXk4GklUwKCgweKxtUEp3MBGPCWw56mRT9IRdh0=";
+  vendorHash = "sha256-7/ANck8wqTYCm9lCiA3vQ/0xLIZn4ivVjSIK6msxhkg=";
 
   ldflags = [
     "-X=main.version=${finalAttrs.version}"
