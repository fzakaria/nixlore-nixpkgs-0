From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libdatachannel: 0.24.6 -> 0.24.7
Date: Sun, 22 Nov 2026 04:30:18 +0000
Message-ID: <591584.patch.9a6ce58e48e8@nixpkgs.nixlore.dev>
In-Reply-To: <591584@nixpkgs.nixlore.dev>
References: <591584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591584/commits/9a6ce58e48e8a825b12d077e67fcd0d70ce1a6f9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libdatachannel/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libdatachannel/package.nix b/pkgs/by-name/li/libdatachannel/package.nix
index 2ddce4bbfd2e..5f65bd1e0869 100644
--- a/pkgs/by-name/li/libdatachannel/package.nix
+++ b/pkgs/by-name/li/libdatachannel/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libdatachannel";
-  version = "0.24.6";
+  version = "0.24.7";
 
   src = fetchFromGitHub {
     owner = "paullouisageneau";
     repo = "libdatachannel";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oHebu5e76ors0Bfvaf96Fa+C/y6MU553DhAxakqiDXU=";
+    hash = "sha256-EcyLDprMGc36j8rwkfzU1evjyPFiCu4IhwfEhYZhZD8=";
   };
 
   outputs = [
