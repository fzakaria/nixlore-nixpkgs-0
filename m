From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitoxide: 0.59.0 -> 0.61.0
Date: Fri, 13 Nov 2026 23:57:09 +0000
Message-ID: <587899.patch.6f88e9640647@nixpkgs.nixlore.dev>
In-Reply-To: <587899@nixpkgs.nixlore.dev>
References: <587899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587899/commits/6f88e96406475701315371cfc4df1ed313daf122
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit dd9f2e7638b9e90d75edf2f8f72ec8aec332a496)
---
 pkgs/by-name/gi/gitoxide/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gitoxide/package.nix b/pkgs/by-name/gi/gitoxide/package.nix
index 5f7c89f1e744..83bae9a06f87 100644
--- a/pkgs/by-name/gi/gitoxide/package.nix
+++ b/pkgs/by-name/gi/gitoxide/package.nix
@@ -18,16 +18,16 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gitoxide";
-  version = "0.59.0";
+  version = "0.61.0";
 
   src = fetchFromGitHub {
     owner = "GitoxideLabs";
     repo = "gitoxide";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TWA2SUoqEVjplEtzTApQ/HZgBkUxDeuf/GcM+qJF4fg=";
+    hash = "sha256-U7UW1CLwOiuru50bdoL+ka4W0FvC06w0lTNjPryQdwQ=";
   };
 
-  cargoHash = "sha256-Mx6iWy1U8/zYzrgVfbpVG73/0lYJS8juupmbbKQlNQY=";
+  cargoHash = "sha256-yEzfxoUAOWj7zMfMKJEA9U/6VuPStMvmUU529/zGae4=";
 
   nativeBuildInputs = [
     cmake
