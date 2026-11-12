From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ulauncher: 5.16.2 -> 5.16.3
Date: Thu, 12 Nov 2026 09:36:40 +0000
Message-ID: <587089.patch.9b5455122d1c@nixpkgs.nixlore.dev>
In-Reply-To: <587089@nixpkgs.nixlore.dev>
References: <587089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587089/commits/9b5455122d1ca9abc09ed95fd65781839941c0bd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ul/ulauncher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ul/ulauncher/package.nix b/pkgs/by-name/ul/ulauncher/package.nix
index a720960263b1..e26ffb29a955 100644
--- a/pkgs/by-name/ul/ulauncher/package.nix
+++ b/pkgs/by-name/ul/ulauncher/package.nix
@@ -25,12 +25,12 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "ulauncher";
-  version = "5.16.2";
+  version = "5.16.3";
   pyproject = true;
 
   src = fetchurl {
     url = "https://github.com/Ulauncher/Ulauncher/releases/download/${finalAttrs.version}/ulauncher_${finalAttrs.version}.tar.gz";
-    hash = "sha256-WiKfURgMdW/aaNKtt2ThZT/vH0tfBa+gGzFjcl9q2qw=";
+    hash = "sha256-XNeqCdAFmgqmGiN3VvOYUuYCmlTlQyRKmW6w3qrdDRI=";
   };
 
   nativeBuildInputs = [
