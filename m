From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valdi: 1.0.7 -> 1.0.8
Date: Sat, 28 Mar 2026 15:42:51 +0000
Message-ID: <504393.patch.24bdc28132bf@nixpkgs.nixlore.dev>
In-Reply-To: <504393@nixpkgs.nixlore.dev>
References: <504393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504393/commits/24bdc28132bf4dcc8869e70b530b65cc0f26f6a3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/valdi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/va/valdi/package.nix b/pkgs/by-name/va/valdi/package.nix
index 310d24389ae4..fb79afa06c9c 100644
--- a/pkgs/by-name/va/valdi/package.nix
+++ b/pkgs/by-name/va/valdi/package.nix
@@ -6,13 +6,13 @@
 
 buildNpmPackage rec {
   pname = "valdi";
-  version = "1.0.7";
+  version = "1.0.8";
 
   src = fetchFromGitHub {
     owner = "Snapchat";
     repo = "Valdi";
-    rev = "57fba0055df5351fa5019168fa164b6e80ed7816";
-    hash = "sha256-vduG/WPhh6zRC5JACav2FPQQZHhdFHfo3wsnncgfFvE=";
+    rev = "e5bec35276f9aa5727384252fdeefff98dd53d6c";
+    hash = "sha256-cXLSZK7duxdgkAnDDJRDgEVdiz6dt08A7KvrmBfX37c=";
   };
 
   passthru.updateScript = ./update.sh;
