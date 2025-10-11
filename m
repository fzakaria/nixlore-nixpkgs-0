From: "Alois Wohlschlager" <alois1@gmx-topmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lixPackageSets.git: 2.94.0-pre-20251001_f1ef994f120a -> 2.94.0-pre-20251010_53d172a30838
Date: Sat, 11 Oct 2025 10:26:43 +0000
Message-ID: <450956.patch.4c62609f6927@nixpkgs.nixlore.dev>
In-Reply-To: <450956@nixpkgs.nixlore.dev>
References: <450956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450956/commits/4c62609f6927e894944a200050f8ac2e8598047f
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/lix/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
index da35192c5e5a..c3cc1f9afc2d 100644
--- a/pkgs/tools/package-management/lix/default.nix
+++ b/pkgs/tools/package-management/lix/default.nix
@@ -217,14 +217,14 @@ lib.makeExtensible (
       attrName = "git";
 
       lix-args = rec {
-        version = "2.94.0-pre-20251001_${builtins.substring 0 12 src.rev}";
+        version = "2.94.0-pre-20251010_${builtins.substring 0 12 src.rev}";
 
         src = fetchFromGitea {
           domain = "git.lix.systems";
           owner = "lix-project";
           repo = "lix";
-          rev = "f1ef994f120a723839a6d837cc2b33914a30a4db";
-          hash = "sha256-Rmq98EchbKygPo+2g0nDsZ7QNMLe+loiMbflV5VKDzc=";
+          rev = "53d172a3083840846043f7579936e0a3e86737e5";
+          hash = "sha256-PPDHXtv6U5oIj8utzIqcH+ZSjMy4vXpv/y8c2I7dZ+g=";
         };
 
         cargoDeps = rustPlatform.fetchCargoVendor {
