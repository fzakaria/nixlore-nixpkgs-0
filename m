From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxlsxwriter: 1.2.3 -> 1.2.4
Date: Wed, 07 Jan 2026 10:39:13 +0000
Message-ID: <477695.patch.0d6cc2ff1b00@nixpkgs.nixlore.dev>
In-Reply-To: <477695@nixpkgs.nixlore.dev>
References: <477695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477695/commits/0d6cc2ff1b004ce763d9ace5b05e973efbe86c30
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jmcnamara/libxlsxwriter/compare/v1.2.3...v1.2.4

Changelog: https://github.com/jmcnamara/libxlsxwriter/blob/refs/tags/v1.2.4/Changes.txt
---
 pkgs/by-name/li/libxlsxwriter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libxlsxwriter/package.nix b/pkgs/by-name/li/libxlsxwriter/package.nix
index ee52431403f8..896c0f47ea00 100644
--- a/pkgs/by-name/li/libxlsxwriter/package.nix
+++ b/pkgs/by-name/li/libxlsxwriter/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "libxlsxwriter";
-  version = "1.2.3";
+  version = "1.2.4";
 
   src = fetchFromGitHub {
     owner = "jmcnamara";
     repo = "libxlsxwriter";
     tag = "v${version}";
-    hash = "sha256-1FUJLsnx0ZNTT66sK7/gbZVo6Se85nbYvtEyoxeOHTI=";
+    hash = "sha256-mbi2jxxlXVyBTXkmSraZn6vMQAJ61PX2vwG10q2Ixos=";
   };
 
   buildInputs = [
