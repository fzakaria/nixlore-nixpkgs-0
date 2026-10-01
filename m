From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansifilter: 2.23 -> 2.24
Date: Thu, 01 Oct 2026 13:02:01 +0000
Message-ID: <569024.patch.69e2510bab2e@nixpkgs.nixlore.dev>
In-Reply-To: <569024@nixpkgs.nixlore.dev>
References: <569024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569024/commits/69e2510bab2e8920f9775eb795824733771fbd20
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ansifilter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/ansifilter/package.nix b/pkgs/by-name/an/ansifilter/package.nix
index 745e150637f8..cf6325e08216 100644
--- a/pkgs/by-name/an/ansifilter/package.nix
+++ b/pkgs/by-name/an/ansifilter/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ansifilter";
-  version = "2.23";
+  version = "2.24";
 
   src = fetchFromGitLab {
     owner = "saalen";
     repo = "ansifilter";
     tag = finalAttrs.version;
-    hash = "sha256-mWqpHfTzVMCHPnDFZ26rQusEWKxaMjQxl8xwDyiLBrc=";
+    hash = "sha256-0ghiBiZ9gPFwQS3rMmAy6PCopZUdsVMVQsFRs0ehMaU=";
   };
 
   nativeBuildInputs = [
