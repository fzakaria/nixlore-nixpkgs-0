From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lomiri.lomiri-gallery-app: 3.2.1 -> 3.2.2
Date: Mon, 09 Nov 2026 20:30:01 +0000
Message-ID: <585675.patch.5daad66be49f@nixpkgs.nixlore.dev>
In-Reply-To: <585675@nixpkgs.nixlore.dev>
References: <585675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585675/commits/5daad66be49f3b5a0fd33efed72af9163f945bc6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lomiri/applications/lomiri-gallery-app/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/lomiri/applications/lomiri-gallery-app/default.nix b/pkgs/desktops/lomiri/applications/lomiri-gallery-app/default.nix
index 05ace3402588..0a3bcee528c9 100644
--- a/pkgs/desktops/lomiri/applications/lomiri-gallery-app/default.nix
+++ b/pkgs/desktops/lomiri/applications/lomiri-gallery-app/default.nix
@@ -24,13 +24,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lomiri-gallery-app";
-  version = "3.2.1";
+  version = "3.2.2";
 
   src = fetchFromGitLab {
     owner = "ubports";
     repo = "development/apps/lomiri-gallery-app";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DdZzLhkOu9ZevcFasAVTRE1ocYvhvTz9jX8U0QnwCig=";
+    hash = "sha256-e1I4L90k2OLFiNpx5h3lEa9pGuogTSCbuXrMHCjGZ0U=";
   };
 
   postPatch =
