From: "farbzen" <dev@farbzen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.tacho-nvim: 0.1.0 -> 0.2.0
Date: Fri, 06 Nov 2026 15:53:53 +0000
Message-ID: <584064.patch.b938118670cf@nixpkgs.nixlore.dev>
In-Reply-To: <584064@nixpkgs.nixlore.dev>
References: <584064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584064/commits/b938118670cf9c4dda97d95eaa720316afebef9b
X-GitHub-Login: farbzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 9defb50cb6c9..56b44d182709 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -17449,12 +17449,12 @@ final: prev: {
 
   tacho-nvim = buildVimPlugin {
     pname = "tacho.nvim";
-    version = "0.1.0";
+    version = "0.2.0";
     src = fetchFromGitHub {
       owner = "farbzen";
       repo = "tacho.nvim";
-      tag = "v0.1.0";
-      hash = "sha256-lJbf9T6EsVYSadYn1aRprFgVWtwe7CEqdnCmUUE9K1M=";
+      tag = "v0.2.0";
+      hash = "sha256-cCYjC4zMUbdFKH7DOmqSd1MpTIX1BFZawkXVWKcag9w=";
     };
     meta.homepage = "https://github.com/farbzen/tacho.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
