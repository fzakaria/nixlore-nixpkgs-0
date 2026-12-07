From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opendht: 4.4.1 -> 4.4.104
Date: Mon, 07 Dec 2026 03:33:25 +0000
Message-ID: <598576.patch.d635634d9290@nixpkgs.nixlore.dev>
In-Reply-To: <598576@nixpkgs.nixlore.dev>
References: <598576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598576/commits/d635634d92908cdc6f70b454aa304b7762ef29d9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opendht/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/opendht/package.nix b/pkgs/by-name/op/opendht/package.nix
index 3b7072ef5167..6c74a4f072b1 100644
--- a/pkgs/by-name/op/opendht/package.nix
+++ b/pkgs/by-name/op/opendht/package.nix
@@ -23,13 +23,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "opendht";
-  version = "4.4.1";
+  version = "4.4.104";
 
   src = fetchFromGitHub {
     owner = "savoirfairelinux";
     repo = "opendht";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-T9p/tWSNrU/MTkrLT3J33pO6q58YCmmHNOb/tbxk3YE=";
+    hash = "sha256-BcH5ufRCiltIEIQAlYRbsbcBq4AlUOasiKmyZRYAHSg=";
   };
 
   nativeBuildInputs = [
