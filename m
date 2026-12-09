From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] badkeys: 0.0.22 -> 0.0.23
Date: Wed, 09 Dec 2026 15:52:07 +0000
Message-ID: <599891.patch.d2af9167c564@nixpkgs.nixlore.dev>
In-Reply-To: <599891@nixpkgs.nixlore.dev>
References: <599891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599891/commits/d2af9167c564c7295a2feb2fc2543aae9f350140
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/badkeys/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/badkeys/package.nix b/pkgs/by-name/ba/badkeys/package.nix
index 3207f253c54d..20783d11c9a2 100644
--- a/pkgs/by-name/ba/badkeys/package.nix
+++ b/pkgs/by-name/ba/badkeys/package.nix
@@ -9,14 +9,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "badkeys";
-  version = "0.0.22";
+  version = "0.0.23";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "badkeys";
     repo = "badkeys";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ylGPxumqROB1GyXhZYi4ow6qqcsvaZFMWb9+c4JaCNs=";
+    hash = "sha256-6QFCFFhWyaKEYzg4/vfm29Ju+nvw3s7jok8x5nrM1Ac=";
   };
 
   build-system = with python3Packages; [
