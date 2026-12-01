From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jython: 2.7.4 -> 2.7.5
Date: Tue, 01 Dec 2026 01:50:16 +0000
Message-ID: <595900.patch.3f7a8aada9ce@nixpkgs.nixlore.dev>
In-Reply-To: <595900@nixpkgs.nixlore.dev>
References: <595900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595900/commits/3f7a8aada9ce18a2efa8cbde22730ddc6f615f9d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jy/jython/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/jy/jython/package.nix b/pkgs/by-name/jy/jython/package.nix
index 31dd29487ab5..23531006de22 100644
--- a/pkgs/by-name/jy/jython/package.nix
+++ b/pkgs/by-name/jy/jython/package.nix
@@ -11,13 +11,13 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "jython";
 
-  version = "2.7.4";
+  version = "2.7.5";
 
   src = fetchFromGitHub {
     owner = "jython";
     repo = "jython";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Ef5pabXjQlVLn+8RE5rSwmxbjr04okBN4jRDMWBMOJo=";
+    hash = "sha256-bNRT9YAV0eLwo22I6zkZbkQ+jT2LyEGJL2kOsmHzQHs=";
   };
 
   nativeBuildInputs = [
