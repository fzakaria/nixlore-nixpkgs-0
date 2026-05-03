From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reco: 5.1.1 -> 5.2.1
Date: Sun, 03 May 2026 07:04:24 +0000
Message-ID: <516048.patch.6bac08dc0c70@nixpkgs.nixlore.dev>
In-Reply-To: <516048@nixpkgs.nixlore.dev>
References: <516048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516048/commits/6bac08dc0c708cdef6bb355daea7f3830fe274b3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reco/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/reco/package.nix b/pkgs/by-name/re/reco/package.nix
index 0dfff8cefcbb..64efebe5a707 100644
--- a/pkgs/by-name/re/reco/package.nix
+++ b/pkgs/by-name/re/reco/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "reco";
-  version = "5.1.1";
+  version = "5.2.1";
 
   src = fetchFromGitHub {
     owner = "ryonakano";
     repo = "reco";
     rev = finalAttrs.version;
-    hash = "sha256-vSVWGXC0QJ20t2MRImBwG8ZTrTLE5Z98GO6No80mCUU=";
+    hash = "sha256-Vy4T3iL1ADcegs69Oa6v5cCjaqYIy1SqzGPKdCwV2n8=";
   };
 
   nativeBuildInputs = [
