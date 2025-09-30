From: "Nikola Knezevic" <nikola@knezevic.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prek: 0.2.2 -> 0.2.3
Date: Tue, 30 Sep 2025 07:52:29 +0000
Message-ID: <447412.patch.431ae80e6fbb@nixpkgs.nixlore.dev>
In-Reply-To: <447412@nixpkgs.nixlore.dev>
References: <447412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447412/commits/431ae80e6fbb32b317f8b0a94fbbd801d672c273
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/j178/prek/releases/tag/v0.2.3

Released on 2025-09-29.
Enhancements

    Add --dry-run to prek auto-update (#806)
    Add a global --log-file flag to specify the log file path (#817)
    Implement hook health check (#798)
    Show error message in quiet mode (#807)

Bug fixes

    Write fail entry into output directly (#811)

Documentation

    Update docs about uv in prek (#810)

Other changes

    Add a security policy for reporting vulnerabilities (#804)
---
 pkgs/by-name/pr/prek/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prek/package.nix b/pkgs/by-name/pr/prek/package.nix
index 44743ec64c90..ee3467f2fc46 100644
--- a/pkgs/by-name/pr/prek/package.nix
+++ b/pkgs/by-name/pr/prek/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "prek";
-  version = "0.2.2";
+  version = "0.2.3";
 
   src = fetchFromGitHub {
     owner = "j178";
     repo = "prek";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hiGfbrE/I0Gmp5G8BOlTnWc8+XeuDc7yyBaw2AfeW40=";
+    hash = "sha256-52NTG+cZLOxCJZvDSZ9vqsyH+J8U38aGlQdWQ2dFOWE=";
   };
 
-  cargoHash = "sha256-8fg80Rluea3MgzHZYhik26UxzpoNcsT8PZp+NqTmhcY=";
+  cargoHash = "sha256-SYJ+ABvIoOW0O+28ofM8YXJwIlFkR84yDZaaehhx0Ks=";
 
   preBuild = ''
     version312_str=$(${python312}/bin/python -c 'import sys; print(sys.version_info[:3])')
