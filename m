From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tunnelx: 2023-09-29 -> 2026-07-10
Date: Thu, 09 Jul 2026 12:59:11 +0000
Message-ID: <539981.patch.8e0ccb3ec426@nixpkgs.nixlore.dev>
In-Reply-To: <539981@nixpkgs.nixlore.dev>
References: <539981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539981/commits/8e0ccb3ec4267e5e1155f0eff8b632af009605bf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tunnelx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tu/tunnelx/package.nix b/pkgs/by-name/tu/tunnelx/package.nix
index 1abab58ca5b6..99ad2f439ead 100644
--- a/pkgs/by-name/tu/tunnelx/package.nix
+++ b/pkgs/by-name/tu/tunnelx/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tunnelx";
-  version = "2023-09-29";
+  version = "2026-07-10";
 
   src = fetchFromGitHub {
     owner = "CaveSurveying";
     repo = "tunnelx";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-4vTtmhVNDXUD7pCiugt+Yl/M3MFsUnzJfpcU9AxnGvA=";
+    hash = "sha256-Dt3kBv81TZ3ZgecMjyWT2ggV/feaCYDABYKkWWEjapc=";
   };
 
   nativeBuildInputs = [
