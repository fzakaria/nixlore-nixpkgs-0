From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dayon: 19.0.0 -> 19.0.1
Date: Fri, 20 Nov 2026 04:16:30 +0000
Message-ID: <590732.patch.c95dd7dbfa57@nixpkgs.nixlore.dev>
In-Reply-To: <590732@nixpkgs.nixlore.dev>
References: <590732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590732/commits/c95dd7dbfa571dd029f5330c203e757228bd88cc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dayon/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/da/dayon/package.nix b/pkgs/by-name/da/dayon/package.nix
index 654f36c6632f..3fc79fa0c7fe 100644
--- a/pkgs/by-name/da/dayon/package.nix
+++ b/pkgs/by-name/da/dayon/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dayon";
-  version = "19.0.0";
+  version = "19.0.1";
 
   src = fetchFromGitHub {
     owner = "RetGal";
     repo = "dayon";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-KhhFdFzlBJrdiX5EPnWFkaArQRoJUU54DfCjc7rCiuc=";
+    hash = "sha256-pEaf6sKr2no9+XiGSPM0cYzWvmHKrJQS+dXRJYqnPVs=";
   };
 
   nativeBuildInputs = [
