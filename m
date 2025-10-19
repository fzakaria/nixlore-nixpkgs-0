From: "Alois Wohlschlager" <alois1@gmx-topmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lixPackageSets.git: 2.94.0-pre-20251010_53d172a30838 -> 2.94.0-pre-20251018_6e2edbff930d
Date: Sun, 19 Oct 2025 14:24:54 +0000
Message-ID: <453547.patch.27b8b10346e2@nixpkgs.nixlore.dev>
In-Reply-To: <453547@nixpkgs.nixlore.dev>
References: <453547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453547/commits/27b8b10346e2ea3143b30d6a591179b8842bfea5
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1820223fa7ea550f16e7d2a51852035a4809783d)
---
 pkgs/tools/package-management/lix/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
index a73e5c6f6518..8c936aee5d46 100644
--- a/pkgs/tools/package-management/lix/default.nix
+++ b/pkgs/tools/package-management/lix/default.nix
@@ -245,14 +245,14 @@ lib.makeExtensible (self: {
     attrName = "git";
 
     lix-args = rec {
-      version = "2.94.0-pre-20251010_${builtins.substring 0 12 src.rev}";
+      version = "2.94.0-pre-20251018_${builtins.substring 0 12 src.rev}";
 
       src = fetchFromGitea {
         domain = "git.lix.systems";
         owner = "lix-project";
         repo = "lix";
-        rev = "53d172a3083840846043f7579936e0a3e86737e5";
-        hash = "sha256-PPDHXtv6U5oIj8utzIqcH+ZSjMy4vXpv/y8c2I7dZ+g=";
+        rev = "6e2edbff930dbf5b17a23e23f0b563e1db201f5b";
+        hash = "sha256-t2f3YDiRTi6GTHc940lwozaxY7RFE1CW7EeNtVYG+FE=";
       };
 
       cargoDeps = rustPlatform.fetchCargoVendor {
