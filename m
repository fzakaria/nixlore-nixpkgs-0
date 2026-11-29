From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reposilite: 3.6.7 -> 3.6.8
Date: Sun, 29 Nov 2026 14:06:53 +0000
Message-ID: <595045.patch.7c5215eda65c@nixpkgs.nixlore.dev>
In-Reply-To: <595045@nixpkgs.nixlore.dev>
References: <595045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595045/commits/7c5215eda65cd2a1d9f08c7fcd630c4cd72a08f4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a26e3b969c7c5a54518064960ab41676754a47bd)
---
 pkgs/by-name/re/reposilite/package.nix  | 4 ++--
 pkgs/by-name/re/reposilite/plugins.json | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/reposilite/package.nix b/pkgs/by-name/re/reposilite/package.nix
index 1880a8a70624..48b69c51264d 100644
--- a/pkgs/by-name/re/reposilite/package.nix
+++ b/pkgs/by-name/re/reposilite/package.nix
@@ -18,11 +18,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "Reposilite";
-  version = "3.6.7";
+  version = "3.6.8";
 
   src = fetchurl {
     url = "https://maven.reposilite.com/releases/com/reposilite/reposilite/${finalAttrs.version}/reposilite-${finalAttrs.version}-all.jar";
-    hash = "sha256-aXTV1F3+ziY4pGA/PKgS6YgUqzMN8DNr/3JgFfdSMo0=";
+    hash = "sha256-TfUN5b4udyyqlXRSXyrcVLu/bCs0w6zUA2Ms/qFZceg=";
   };
 
   dontUnpack = true;
diff --git a/pkgs/by-name/re/reposilite/plugins.json b/pkgs/by-name/re/reposilite/plugins.json
index f17846566802..6e6f736d046a 100644
--- a/pkgs/by-name/re/reposilite/plugins.json
+++ b/pkgs/by-name/re/reposilite/plugins.json
@@ -1,6 +1,6 @@
 {
   "checksum": "sha256-HprBnE5TAD9twBMlzLL96XgjDN+DFHt2z5+KR91Y1MU=",
-  "groovy": "sha256-BdOmVpDOfJbDvQvRhyJzYF5j6jr31ekstqksHUgLEsU=",
+  "groovy": "sha256-qyWebYXRkSY5dsfLJ2TQPjOmzvBVEfE3LkSnP7juukE=",
   "migration": "sha256-WKL2tLNx86tXkjvoowzGrPnYrl7WlJtVeuyMwWq9gP0=",
   "prometheus": "sha256-pzX8rTZ2vOg176wjecr3h7deB4lzSOT74syod4AxNF4=",
   "swagger": "sha256-FBshJKrHiA2E2ePKDQv/zO7DXINWXT5frpc8CjShBE0="
