From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] authoscope: 0.8.1 -> 0.9.0
Date: Mon, 26 Oct 2026 13:59:39 +0000
Message-ID: <579231.patch.36811ae02113@nixpkgs.nixlore.dev>
In-Reply-To: <579231@nixpkgs.nixlore.dev>
References: <579231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579231/commits/36811ae0211314db8aa946d2d7d83a226e548039
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kpcyrd/authoscope/compare/v0.8.1...v0.9.0

Changelog: https://github.com/kpcyrd/authoscope/releases/tag/v0.9.0
---
 pkgs/by-name/au/authoscope/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/au/authoscope/package.nix b/pkgs/by-name/au/authoscope/package.nix
index a03421e2278a..30a1ad2b0b58 100644
--- a/pkgs/by-name/au/authoscope/package.nix
+++ b/pkgs/by-name/au/authoscope/package.nix
@@ -12,16 +12,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "authoscope";
-  version = "0.8.1";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "kpcyrd";
     repo = "authoscope";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SKgb/N249s0+Rb59moBT/MeFb4zAAElCMQJto0diyUk=";
+    hash = "sha256-fLK5AmRuFpj/5pKA451aV0R0TC4zUQqrNPOiFS/CCTk=";
   };
 
-  cargoHash = "sha256-TagEeT6EgvFgdEc/M7dVn9vC1TmAA2zou5ZoWX46fOI=";
+  cargoHash = "sha256-uS1ALPYsv+YEY0z24GDwQe0foQMBl8e29ExarTnRQps=";
 
   nativeBuildInputs = [
     installShellFiles
