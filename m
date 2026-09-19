From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-html-languageserver: 1.136.1 -> 1.138.0
Date: Sat, 19 Sep 2026 10:22:09 +0000
Message-ID: <564872.patch.6a53c59c73fa@nixpkgs.nixlore.dev>
In-Reply-To: <564872@nixpkgs.nixlore.dev>
References: <564872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564872/commits/6a53c59c73fa1792f769bd8b541e9b8681015aff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vs/vscode-html-languageserver/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vs/vscode-html-languageserver/package.nix b/pkgs/by-name/vs/vscode-html-languageserver/package.nix
index 4bc31f06e332..380fe87d0649 100644
--- a/pkgs/by-name/vs/vscode-html-languageserver/package.nix
+++ b/pkgs/by-name/vs/vscode-html-languageserver/package.nix
@@ -9,18 +9,18 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "vscode-html-languageserver";
-  version = "1.136.1";
+  version = "1.138.0";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "vscode";
     tag = finalAttrs.version;
-    hash = "sha256-Y6FRttdpn353w/ykJbaE+NjM1NfXQewl9Fgux7m10lk=";
+    hash = "sha256-PQqCs0tXjwEMjvHCuIRO6lc4ih2vISMrtXZrgl4Jypg=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/extensions/html-language-features/server";
 
-  npmDepsHash = "sha256-3LdWhp2wJwa0jQgkVZPH3ae8RexS1SU07xaPjM+XcWQ=";
+  npmDepsHash = "sha256-sE4tqJPE9aOhpPbV6Q0ZBFVJw8TlQ+osiSxV2pfC6Fw=";
 
   __structuredAttrs = true;
 
