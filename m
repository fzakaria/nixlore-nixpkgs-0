From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cider-2: 4.0.9.1 -> 4.0.9
Date: Sun, 19 Jul 2026 10:52:19 +0000
Message-ID: <543478.patch.bf1a68c1fd4c@nixpkgs.nixlore.dev>
In-Reply-To: <543478@nixpkgs.nixlore.dev>
References: <543478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543478/commits/bf1a68c1fd4c60033c905bb1d8998675f260bf20
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/cider-2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ci/cider-2/package.nix b/pkgs/by-name/ci/cider-2/package.nix
index 501fd5abebf6..28a29fb4b32b 100644
--- a/pkgs/by-name/ci/cider-2/package.nix
+++ b/pkgs/by-name/ci/cider-2/package.nix
@@ -18,11 +18,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "cider-2";
-  version = "4.0.9.1";
+  version = "4.0.9";
 
   src = fetchurl {
     url = "https://repo.cider.sh/apt/pool/main/cider-v${finalAttrs.version}-linux-x64.deb";
-    hash = "sha256-MsA6lK3PsyOEx938FgJFx8l9oqwoM3FzIK5goF73lTs=";
+    hash = "sha256-JyWEqlG+fLlMu2Bph1571DO50LQyXb1wfTOVio8Jc1U=";
   };
 
   nativeBuildInputs = [
