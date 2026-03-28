From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diff-pdf: 0.5.2 -> 0.5.3
Date: Sat, 28 Mar 2026 15:16:52 +0000
Message-ID: <504387.patch.cc348cabb97f@nixpkgs.nixlore.dev>
In-Reply-To: <504387@nixpkgs.nixlore.dev>
References: <504387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504387/commits/cc348cabb97fa6bfae2353dab7ef5e31bc9805f4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/diff-pdf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/diff-pdf/package.nix b/pkgs/by-name/di/diff-pdf/package.nix
index b0e258f82e63..de350a5e6d9d 100644
--- a/pkgs/by-name/di/diff-pdf/package.nix
+++ b/pkgs/by-name/di/diff-pdf/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation rec {
   pname = "diff-pdf";
-  version = "0.5.2";
+  version = "0.5.3";
 
   src = fetchFromGitHub {
     owner = "vslavik";
     repo = "diff-pdf";
     rev = "v${version}";
-    sha256 = "sha256-6aKF3Xqp/1BoHEiZVZJSemTjn5Qwwr3QyhsXOIjTr08=";
+    sha256 = "sha256-Cx1gp7wazaXB/LcUTe7Pas8iLl4TU1Jyt/1AeTu6YEA=";
   };
 
   nativeBuildInputs = [
