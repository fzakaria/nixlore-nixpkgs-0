From: "Lee Bousfield" <ljbousfield@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] hyprgraphics: Enable separateDebugInfo
Date: Thu, 02 Jul 2026 20:24:49 +0000
Message-ID: <537928.patch.a33f8ea944ff@nixpkgs.nixlore.dev>
In-Reply-To: <537928@nixpkgs.nixlore.dev>
References: <537928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537928/commits/a33f8ea944ff7b32a07e114853837213e262f77f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fb1ea5c439c943d8561b25293a75c298bc73fc9d)
---
 pkgs/by-name/hy/hyprgraphics/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/hy/hyprgraphics/package.nix b/pkgs/by-name/hy/hyprgraphics/package.nix
index 3ef60dbbd679..f86e13d8b3fb 100644
--- a/pkgs/by-name/hy/hyprgraphics/package.nix
+++ b/pkgs/by-name/hy/hyprgraphics/package.nix
@@ -59,6 +59,9 @@ gcc15Stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  cmakeBuildType = "RelWithDebInfo";
+  separateDebugInfo = true;
+
   passthru = {
     updateScript = nix-update-script { };
   };
