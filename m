From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitoxide: 0.59.0 -> 0.61.0
Date: Thu, 12 Nov 2026 12:06:11 +0000
Message-ID: <587160.patch.dd9f2e7638b9@nixpkgs.nixlore.dev>
In-Reply-To: <587160@nixpkgs.nixlore.dev>
References: <587160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587160/commits/dd9f2e7638b9e90d75edf2f8f72ec8aec332a496
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitoxide/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gitoxide/package.nix b/pkgs/by-name/gi/gitoxide/package.nix
index 781d3e523e84..626037c17af8 100644
--- a/pkgs/by-name/gi/gitoxide/package.nix
+++ b/pkgs/by-name/gi/gitoxide/package.nix
@@ -19,16 +19,16 @@ let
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
