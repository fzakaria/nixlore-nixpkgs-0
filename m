From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guile-hoot: 0.9.0 -> 0.10.0
Date: Wed, 04 Nov 2026 04:48:22 +0000
Message-ID: <582988.patch.43bbb62c5382@nixpkgs.nixlore.dev>
In-Reply-To: <582988@nixpkgs.nixlore.dev>
References: <582988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582988/commits/43bbb62c538215dab29c0c169e3c92dce485c615
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-hoot/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gu/guile-hoot/package.nix b/pkgs/by-name/gu/guile-hoot/package.nix
index db9bdb42a57b..7a0c7d30d587 100644
--- a/pkgs/by-name/gu/guile-hoot/package.nix
+++ b/pkgs/by-name/gu/guile-hoot/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "guile-hoot";
-  version = "0.9.0";
+  version = "0.10.0";
 
   src = fetchFromCodeberg {
     owner = "spritely";
     repo = "hoot";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZzWGdLKiJF9lBKrlX7jCKnPlmWRi1dDB4zrfkIOMpQU=";
+    hash = "sha256-pTf1CzGAPSOrMKIaDcEHaJb7SDw/HNYODgkl/ULDuxM=";
   };
 
   nativeBuildInputs = [
