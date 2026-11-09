From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cyclonedds: 11.0.1 -> 11.1.0
Date: Mon, 09 Nov 2026 16:00:17 +0000
Message-ID: <585545.patch.26d6590fa032@nixpkgs.nixlore.dev>
In-Reply-To: <585545@nixpkgs.nixlore.dev>
References: <585545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585545/commits/26d6590fa0321cf66aaf2760d5ab07f54f97e12c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cy/cyclonedds/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cy/cyclonedds/package.nix b/pkgs/by-name/cy/cyclonedds/package.nix
index 4a879067aa51..068db6be3357 100644
--- a/pkgs/by-name/cy/cyclonedds/package.nix
+++ b/pkgs/by-name/cy/cyclonedds/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cyclonedds";
-  version = "11.0.1";
+  version = "11.1.0";
 
   src = fetchFromGitHub {
     owner = "eclipse-cyclonedds";
     repo = "cyclonedds";
     tag = finalAttrs.version;
-    hash = "sha256-+p1J6xEwrUPLheuQL4gm4x1e6rH/+qYsWc9eeJrmRR4=";
+    hash = "sha256-7WfSAO12tKh33q71inmlQkaziiePVW4W+H9JRHZJJ1E=";
   };
 
   nativeBuildInputs = [ cmake ];
