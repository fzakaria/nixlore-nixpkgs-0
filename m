From: "Leonard Sheng Sheng Lee" <leonard.sheng.sheng.lee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azure-mcp: 3.0.0-beta.33 -> 4.0.0-beta.10
Date: Wed, 25 Nov 2026 09:11:18 +0000
Message-ID: <592949.patch.d40348292856@nixpkgs.nixlore.dev>
In-Reply-To: <592949@nixpkgs.nixlore.dev>
References: <592949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592949/commits/d403482928561b12c5ea781860db6d935d545525
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/microsoft/mcp/compare/Azure.Mcp.Server-3.0.0-beta.33...Azure.Mcp.Server-4.0.0-beta.10

Changelog: https://github.com/microsoft/mcp/releases/tag/Azure.Mcp.Server-4.0.0-beta.10

Signed-off-by: Leonard Sheng Sheng Lee <leonard.sheng.sheng.lee@gmail.com>
---
 pkgs/by-name/az/azure-mcp/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/az/azure-mcp/package.nix b/pkgs/by-name/az/azure-mcp/package.nix
index 6bcffb7aadf4..587740b8b267 100644
--- a/pkgs/by-name/az/azure-mcp/package.nix
+++ b/pkgs/by-name/az/azure-mcp/package.nix
@@ -8,23 +8,23 @@
 }:
 
 let
-  version = "3.0.0-beta.33";
+  version = "4.0.0-beta.10";
   srcs = {
     x86_64-linux = {
       url = "https://github.com/microsoft/mcp/releases/download/Azure.Mcp.Server-${version}/Azure.Mcp.Server-linux-x64-native.zip";
-      hash = "sha256-Zm55CQkPGvdHJDOqeh9A5wBX4HNXg/h2rhkfGRqy0Zk=";
+      hash = "sha256-ZzGLJ7EN/j7edXvy2mD5UKbDdBW1WAiaPkmthpE9SQU=";
     };
     aarch64-linux = {
       url = "https://github.com/microsoft/mcp/releases/download/Azure.Mcp.Server-${version}/Azure.Mcp.Server-linux-arm64.zip";
-      hash = "sha256-UY4cYtJE74+dWpOjq9ddhhjCPRavCwvA+VqFLabIV1o=";
+      hash = "sha256-jhkMR7SfplBVU9iUETNzf4qLivwH8IkpYkvYaI+wpIc=";
     };
     x86_64-darwin = {
       url = "https://github.com/microsoft/mcp/releases/download/Azure.Mcp.Server-${version}/Azure.Mcp.Server-osx-x64.zip";
-      hash = "sha256-aLGpa+DZBKzPlAqMDv3vg7ioN8+DL7AsyhsQvVRywnw=";
+      hash = "sha256-2HN/6RXoaPw6+jvQvRYLQhKkKLekchaKKzWateZnQVs=";
     };
     aarch64-darwin = {
       url = "https://github.com/microsoft/mcp/releases/download/Azure.Mcp.Server-${version}/Azure.Mcp.Server-osx-arm64.zip";
-      hash = "sha256-HYvRa3/G+ZJ70w8RKKIoYX9UlOorKwjMheAvHYC8uss=";
+      hash = "sha256-DOtxfadYZt9bjayi6nBiXyoHsj30wEeNsnXNG+KcejQ=";
     };
   };
   unavailable = throw "azure-mcp package is not available for this platform.";
