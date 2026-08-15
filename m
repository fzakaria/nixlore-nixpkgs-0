From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fmi-reference-fmus: 0.0.40 -> 0.0.41
Date: Sat, 15 Aug 2026 15:50:09 +0000
Message-ID: <553019.patch.64bfaa85df5b@nixpkgs.nixlore.dev>
In-Reply-To: <553019@nixpkgs.nixlore.dev>
References: <553019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553019/commits/64bfaa85df5bb2900c647f317445f62341733642
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fm/fmi-reference-fmus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fm/fmi-reference-fmus/package.nix b/pkgs/by-name/fm/fmi-reference-fmus/package.nix
index 229aade9b5fe..e23d33330e52 100644
--- a/pkgs/by-name/fm/fmi-reference-fmus/package.nix
+++ b/pkgs/by-name/fm/fmi-reference-fmus/package.nix
@@ -15,12 +15,12 @@ assert lib.asserts.assertMsg (
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "reference-fmus";
-  version = "0.0.40";
+  version = "0.0.41";
   src = fetchFromGitHub {
     owner = "modelica";
     repo = "reference-fmus";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-GRyvfOncJ6PPQpqxFELlIEZCijcxnSAzbPilmMEwmJQ=";
+    hash = "sha256-RI57hQqoWtOwUEDfEzPk8sZZ2imiDhbKZj4FHdvOvNY=";
   };
 
   nativeBuildInputs = [ cmake ];
