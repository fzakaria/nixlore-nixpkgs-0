From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nng: 1.12.0 -> 1.12.1
Date: Sun, 23 Aug 2026 02:05:44 +0000
Message-ID: <555585.patch.03ff0aaed250@nixpkgs.nixlore.dev>
In-Reply-To: <555585@nixpkgs.nixlore.dev>
References: <555585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555585/commits/03ff0aaed2504c40e79f7207f14d1019bdb55f8d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nn/nng/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nn/nng/package.nix b/pkgs/by-name/nn/nng/package.nix
index 87e980c0e29d..63fa4b18c7c3 100644
--- a/pkgs/by-name/nn/nng/package.nix
+++ b/pkgs/by-name/nn/nng/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nng";
-  version = "1.12.0";
+  version = "1.12.1";
 
   src = fetchFromGitHub {
     owner = "nanomsg";
     repo = "nng";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-czfZYx4d8El6QOcvLhpBd82UpC4cDYI/HfYS2QOUezY=";
+    hash = "sha256-BU075e1DYgGpx9nJl5xZSk3aSXQu6B7q+hbwrdUFA3k=";
   };
 
   nativeBuildInputs = [
