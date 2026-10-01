From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openbao: 2.7.0 -> 2.7.1
Date: Thu, 01 Oct 2026 14:17:19 +0000
Message-ID: <569042.patch.945798193a64@nixpkgs.nixlore.dev>
In-Reply-To: <569042@nixpkgs.nixlore.dev>
References: <569042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569042/commits/945798193a64dc4d7ecd2bdee4895cc4b161f652
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openbao/openbao/compare/v2.7.0...v2.7.1

Changelog: https://github.com/openbao/openbao/blob/v2.7.1/CHANGELOG.md
---
 pkgs/by-name/op/openbao/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openbao/package.nix b/pkgs/by-name/op/openbao/package.nix
index 340aded1d0a0..0a66c2a3ef67 100644
--- a/pkgs/by-name/op/openbao/package.nix
+++ b/pkgs/by-name/op/openbao/package.nix
@@ -12,16 +12,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "openbao";
-  version = "2.7.0";
+  version = "2.7.1";
 
   src = fetchFromGitHub {
     owner = "openbao";
     repo = "openbao";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FX/MQarIq4f4zdNoVlq8WJ+fsN2r1U/n4ISXloBc29g=";
+    hash = "sha256-SPmFX4gApN49399Yi8r+1TEJS8i9GD2KGy621axRNPk=";
   };
 
-  vendorHash = "sha256-XAXzFzZcdAiAdW+rOJ8AmoPQLv/GOf5h11To11jVhg4=";
+  vendorHash = "sha256-cm5NiwDX8TgH77vDLea37eRJi5CAIVQGspy65uCq24U=";
 
   proxyVendor = true;
 
