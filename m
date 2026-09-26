From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mio: fix version, modernize
Date: Sat, 26 Sep 2026 22:45:02 +0000
Message-ID: <567263.patch.4312617bb85a@nixpkgs.nixlore.dev>
In-Reply-To: <567263@nixpkgs.nixlore.dev>
References: <567263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567263/commits/4312617bb85a8bf270060530639333373fa57b37
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mio/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mi/mio/package.nix b/pkgs/by-name/mi/mio/package.nix
index 845408564c58..d3f1fef08065 100644
--- a/pkgs/by-name/mi/mio/package.nix
+++ b/pkgs/by-name/mi/mio/package.nix
@@ -7,7 +7,10 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mio";
-  version = "unstable-2023-03-03";
+  version = "0-unstable-2023-03-03";
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "vimpunk";
