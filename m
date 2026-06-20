From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hashes: 1.1.2 -> 1.1.4
Date: Sat, 20 Jun 2026 22:18:39 +0000
Message-ID: <533749.patch.80c1ad36d196@nixpkgs.nixlore.dev>
In-Reply-To: <533749@nixpkgs.nixlore.dev>
References: <533749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533749/commits/80c1ad36d1966b4b22b9bbb3c86b16a289c16261
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hashes/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/hashes/package.nix b/pkgs/by-name/ha/hashes/package.nix
index 2c5a2313779a..15d7e0e1a47d 100644
--- a/pkgs/by-name/ha/hashes/package.nix
+++ b/pkgs/by-name/ha/hashes/package.nix
@@ -19,7 +19,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "hashes";
-  version = "1.1.2";
+  version = "1.1.4";
 
   pyproject = false;
 
@@ -27,7 +27,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "zefr0x";
     repo = "hashes";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Nyf7jED6LnsFu86zWhRh05sdGKwVAybVsGLGFFsz6eA=";
+    hash = "sha256-PbS0WOrolPz67kdx+wnyp8owBEwvRYXfqYQZcEmKZZQ=";
   };
 
   nativeBuildInputs = [
