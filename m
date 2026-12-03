From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diff-pdf: 0.5.3 -> 0.6.0
Date: Thu, 03 Dec 2026 18:05:35 +0000
Message-ID: <597150.patch.3fd56fb1a75b@nixpkgs.nixlore.dev>
In-Reply-To: <597150@nixpkgs.nixlore.dev>
References: <597150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597150/commits/3fd56fb1a75b8bd8e613c3277e538beab8c02928
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/diff-pdf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/diff-pdf/package.nix b/pkgs/by-name/di/diff-pdf/package.nix
index de350a5e6d9d..3369a938c257 100644
--- a/pkgs/by-name/di/diff-pdf/package.nix
+++ b/pkgs/by-name/di/diff-pdf/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation rec {
   pname = "diff-pdf";
-  version = "0.5.3";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "vslavik";
     repo = "diff-pdf";
     rev = "v${version}";
-    sha256 = "sha256-Cx1gp7wazaXB/LcUTe7Pas8iLl4TU1Jyt/1AeTu6YEA=";
+    sha256 = "sha256-j0zyqAsRBsbIdlE9nG5SCaCvWrHzR1wiF0aGWyreLqE=";
   };
 
   nativeBuildInputs = [
