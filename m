From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-java-format: 1.37.0 -> 2.0.0
Date: Fri, 30 Oct 2026 15:46:38 +0000
Message-ID: <581025.patch.788e3b1f6ff0@nixpkgs.nixlore.dev>
In-Reply-To: <581025@nixpkgs.nixlore.dev>
References: <581025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581025/commits/788e3b1f6ff0a17c44b6b16d968c2949b50b2090
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/google-java-format/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/google-java-format/package.nix b/pkgs/by-name/go/google-java-format/package.nix
index 2ccc1a9c3219..93c558540173 100644
--- a/pkgs/by-name/go/google-java-format/package.nix
+++ b/pkgs/by-name/go/google-java-format/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "google-java-format";
-  version = "1.37.0";
+  version = "2.0.0";
   __structuredAttrs = true;
 
   src = fetchurl {
-    sha256 = "sha256-g0sqDDjLd0lTMiqEtco/L0DdMVZlCzzUTTt0Q0WWL3o=";
+    sha256 = "sha256-x4/rSMVJ+nEUt+oR2ztFaAj3s3H/6E5mQ6RN0vlYhjk=";
     url = "https://github.com/google/google-java-format/releases/download/v${finalAttrs.version}/google-java-format-${finalAttrs.version}-all-deps.jar";
   };
 
