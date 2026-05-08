From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] projclean: 0.8.0 -> 0.9.0
Date: Fri, 08 May 2026 04:44:13 +0000
Message-ID: <517914.patch.7eae1128f378@nixpkgs.nixlore.dev>
In-Reply-To: <517914@nixpkgs.nixlore.dev>
References: <517914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517914/commits/7eae1128f3781de5d8bc7122a59740fc4ff70604
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/projclean/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/projclean/package.nix b/pkgs/by-name/pr/projclean/package.nix
index 221b34554dae..a6322a294b15 100644
--- a/pkgs/by-name/pr/projclean/package.nix
+++ b/pkgs/by-name/pr/projclean/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "projclean";
-  version = "0.8.0";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "sigoden";
     repo = "projclean";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EScezOsfiirg8YbhteFxuVTodeup8tUzZdcrWveJxWE=";
+    hash = "sha256-lVXqaN8zaJ/T9ot2ONKjOJfejWjsHLNG3d3o8sdaYQM=";
   };
 
-  cargoHash = "sha256-9atTgWg1iYCeXsRLLMOR87CbpIezD3ozMMOgumRNKAg=";
+  cargoHash = "sha256-jVONodcFCdjKOt7GkIUlWw+4yisDNJ/srqqP99gdsAc=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
