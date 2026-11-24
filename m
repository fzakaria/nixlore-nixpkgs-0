From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxlsxwriter: 1.2.4 -> 1.2.5
Date: Tue, 24 Nov 2026 03:54:47 +0000
Message-ID: <592415.patch.0c2a6cbad07e@nixpkgs.nixlore.dev>
In-Reply-To: <592415@nixpkgs.nixlore.dev>
References: <592415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592415/commits/0c2a6cbad07e752b3ce1bba94d8f813b0fc94e92
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxlsxwriter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libxlsxwriter/package.nix b/pkgs/by-name/li/libxlsxwriter/package.nix
index 182afcf4981e..8d06567a4b35 100644
--- a/pkgs/by-name/li/libxlsxwriter/package.nix
+++ b/pkgs/by-name/li/libxlsxwriter/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libxlsxwriter";
-  version = "1.2.4";
+  version = "1.2.5";
 
   src = fetchFromGitHub {
     owner = "jmcnamara";
     repo = "libxlsxwriter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mbi2jxxlXVyBTXkmSraZn6vMQAJ61PX2vwG10q2Ixos=";
+    hash = "sha256-iDXR/1hOCHX4JS7O2HFmsHEec3XhIem4xT9VRzHqb5Q=";
   };
 
   buildInputs = [
