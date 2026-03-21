From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencode-claude-auth: 0.5.5 -> 0.7.3
Date: Sat, 21 Mar 2026 08:04:56 +0000
Message-ID: <501877.patch.b73bce6bc669@nixpkgs.nixlore.dev>
In-Reply-To: <501877@nixpkgs.nixlore.dev>
References: <501877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501877/commits/b73bce6bc6698b5c0c793543b145745f94a59c66
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencode-claude-auth/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opencode-claude-auth/package.nix b/pkgs/by-name/op/opencode-claude-auth/package.nix
index 24ada2f9b246..73c6cbab92d0 100644
--- a/pkgs/by-name/op/opencode-claude-auth/package.nix
+++ b/pkgs/by-name/op/opencode-claude-auth/package.nix
@@ -7,16 +7,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "opencode-claude-auth";
-  version = "0.5.5";
+  version = "0.7.3";
 
   src = fetchFromGitHub {
     owner = "griffinmartin";
     repo = "opencode-claude-auth";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ntqMpyXOyOvtZVbe5nZmQ3COxW3kM7IG8CCUbGWYYEk=";
+    hash = "sha256-gUvtvOfJLgcPu5OR+wb8nH5AFp7r5HvuGtTr4fUa+lo=";
   };
 
-  npmDepsHash = "sha256-j4h/PUVWcgW9XRnaUqpMSdfb9TZtQfp1cOfxwG4FX5A=";
+  npmDepsHash = "sha256-sEavFoCmzitfZqSVvjSYP2FzwzlY4MCGtnAMWDhSgfU=";
 
   passthru.updateScript = nix-update-script { };
 
