From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firejail: 0.9.80 -> 0.9.82
Date: Mon, 02 Nov 2026 16:56:46 +0000
Message-ID: <582313.patch.1879a1d9d78c@nixpkgs.nixlore.dev>
In-Reply-To: <582313@nixpkgs.nixlore.dev>
References: <582313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582313/commits/1879a1d9d78c3cd369c3efb146d3f15aaa2152b5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firejail/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fi/firejail/package.nix b/pkgs/by-name/fi/firejail/package.nix
index 5a6af45aed8c..95ceaf759275 100644
--- a/pkgs/by-name/fi/firejail/package.nix
+++ b/pkgs/by-name/fi/firejail/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "firejail";
-  version = "0.9.80";
+  version = "0.9.82";
 
   src = fetchFromGitHub {
     owner = "netblue30";
     repo = "firejail";
     rev = finalAttrs.version;
-    sha256 = "sha256-rw1hNX8QFy5UFDx4vaYiiWV+hy7ji6XY6eEPvieGQoM=";
+    sha256 = "sha256-kU0C/de4HjhKSbQ2bu46WT8kp5EbdRaEn4S/mPqGRY8=";
   };
 
   nativeBuildInputs = [
