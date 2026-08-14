From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openpgp-ca: 0.14.0 -> 0.14.1
Date: Fri, 14 Aug 2026 12:29:39 +0000
Message-ID: <552635.patch.111bc849e07f@nixpkgs.nixlore.dev>
In-Reply-To: <552635@nixpkgs.nixlore.dev>
References: <552635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552635/commits/111bc849e07fdc04b738e2ffe5e5b9de3e8eb802
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openpgp-ca/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openpgp-ca/package.nix b/pkgs/by-name/op/openpgp-ca/package.nix
index 522c980a65c4..1e310229002f 100644
--- a/pkgs/by-name/op/openpgp-ca/package.nix
+++ b/pkgs/by-name/op/openpgp-ca/package.nix
@@ -13,16 +13,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "openpgp-ca";
-  version = "0.14.0";
+  version = "0.14.1";
 
   src = fetchFromGitLab {
     owner = "openpgp-ca";
     repo = "openpgp-ca";
     rev = "openpgp-ca/v${finalAttrs.version}";
-    hash = "sha256-71SApct2yQV3ueWDlZv7ScK1s0nWWS57cPCvoMutlLA=";
+    hash = "sha256-JbT/YB1FBYjibRMTQhT7l7ZmtjVnmrcTEQZpJL++Whc=";
   };
 
-  cargoHash = "sha256-uftsBw8ZegnaoFel/wEqCMhVxiGR13jKbKqVSm+23T4=";
+  cargoHash = "sha256-LT2GZrz0fspYuM/NwhM4dbV2votxSou20l4TbIg2D3A=";
 
   nativeBuildInputs = [
     pkg-config
