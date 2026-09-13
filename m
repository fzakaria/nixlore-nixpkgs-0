From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] helio-workstation: 3.17 -> 3.18
Date: Sun, 13 Sep 2026 00:46:55 +0000
Message-ID: <562728.patch.c5ba90690ada@nixpkgs.nixlore.dev>
In-Reply-To: <562728@nixpkgs.nixlore.dev>
References: <562728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562728/commits/c5ba90690adab3eb19063876f942d256c539e2e0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/helio-workstation/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/he/helio-workstation/package.nix b/pkgs/by-name/he/helio-workstation/package.nix
index 6e190a1c5707..4f149dce816e 100644
--- a/pkgs/by-name/he/helio-workstation/package.nix
+++ b/pkgs/by-name/he/helio-workstation/package.nix
@@ -20,14 +20,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "helio-workstation";
-  version = "3.17";
+  version = "3.18";
 
   src = fetchFromGitHub {
     owner = "helio-fm";
     repo = "helio-sequencer";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-uEo4dxwc1HksYGU5ssYp3rLugszSir2kKo4XxgqvSno=";
+    hash = "sha256-pdKBN51c6e3rNRu4pZiw8F6+l86ARsDl0dWBv1VHXxs=";
   };
 
   buildInputs = [
