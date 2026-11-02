From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] har-to-k6: 0.14.16 -> 0.14.17
Date: Mon, 02 Nov 2026 12:19:49 +0000
Message-ID: <582209.patch.17fb6b774bf0@nixpkgs.nixlore.dev>
In-Reply-To: <582209@nixpkgs.nixlore.dev>
References: <582209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582209/commits/17fb6b774bf0f600ebb5fe354c27ddc974a4a205
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/har-to-k6/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ha/har-to-k6/package.nix b/pkgs/by-name/ha/har-to-k6/package.nix
index f3ec88117d5e..757b4e6e065e 100644
--- a/pkgs/by-name/ha/har-to-k6/package.nix
+++ b/pkgs/by-name/ha/har-to-k6/package.nix
@@ -8,18 +8,18 @@
 
 buildNpmPackage rec {
   pname = "har-to-k6";
-  version = "0.14.16";
+  version = "0.14.17";
 
   src = fetchFromGitHub {
     owner = "grafana";
     repo = "har-to-k6";
     tag = "v${version}";
-    hash = "sha256-7Y7iiRGZJrTiqK6WXAI2pTyqYcJACKP0crdwiMjXIvo=";
+    hash = "sha256-pKYvzWWYYnoB4c6I9BmnZ+JM12n+Vc5AlQmsNz4OjJk=";
   };
 
   dontNpmBuild = true;
 
-  npmDepsHash = "sha256-eV8KG9pjUXy/Qmpc0+0I3muxDlWHU+a5dRmqenb3GGs=";
+  npmDepsHash = "sha256-kDeUyhXSNLpkvS8I0jl1xZlPtaPrp3CaOkzq4hXlNmg=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
