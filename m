From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ugm: 1.9.0 -> 1.10.0
Date: Sun, 08 Nov 2026 08:56:03 +0000
Message-ID: <584869.patch.3c5112fbb353@nixpkgs.nixlore.dev>
In-Reply-To: <584869@nixpkgs.nixlore.dev>
References: <584869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584869/commits/3c5112fbb353ce5cdc230d7d5031a41d09ee8468
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ariasmn/ugm/releases/tag/v1.10.0

Assisted-by: Claude Code
---
 pkgs/by-name/ug/ugm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ug/ugm/package.nix b/pkgs/by-name/ug/ugm/package.nix
index 8f6d872e14c8..99781b712bc0 100644
--- a/pkgs/by-name/ug/ugm/package.nix
+++ b/pkgs/by-name/ug/ugm/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "ugm";
-  version = "1.9.0";
+  version = "1.10.0";
 
   src = fetchFromGitHub {
     owner = "ariasmn";
     repo = "ugm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-W4oHJAEppb17t1kxKxDF5fVZkqhOtvm7gCtlmSg7YFA=";
+    hash = "sha256-rsUK52mFT2wsN8B+Y96QOepoxI+ocxUgzMH0/zmNXn8=";
   };
 
-  vendorHash = "sha256-W9v52cxhXdNyW5RGk+SoA1u7Yid+63YYdd9YaGKEWDs=";
+  vendorHash = "sha256-npVr9Gf+MwMpURyWqhzbpqJYNg+82KGPGfN5uSSdK8A=";
 
   nativeBuildInputs = [ makeWrapper ];
 
