From: "Dmitry Ivankov" <boltzmannrain@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bazel_8.examples: fix FOD hashes for rust
Date: Thu, 15 Jan 2026 19:14:08 +0000
Message-ID: <480453.patch.c755d0024c16@nixpkgs.nixlore.dev>
In-Reply-To: <480453@nixpkgs.nixlore.dev>
References: <480453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480453/commits/c755d0024c164adabef2eaf6ae8581d955f9a29b
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bazel_8/examples.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ba/bazel_8/examples.nix b/pkgs/by-name/ba/bazel_8/examples.nix
index d859784b4714..ff71c5ff276f 100644
--- a/pkgs/by-name/ba/bazel_8/examples.nix
+++ b/pkgs/by-name/ba/bazel_8/examples.nix
@@ -108,10 +108,10 @@ in
     bazelVendorDepsFOD = {
       outputHash =
         {
-          aarch64-darwin = "sha256-0QtaPtcBljyhiJGwA8ctSpi+UQp/9q/ZoHUHORizmlY=";
-          aarch64-linux = "sha256-zpiwQ8OB8KhY+kxSXlSOd/zmoH1VGYDGgojf4Or04pQ=";
-          x86_64-darwin = "sha256-+tCDSuYkon1DEARwWTYABJbmysSNAK9vy0tCm8YsGjQ=";
-          x86_64-linux = "sha256-wCWSRc20Yr/hdXn8szbhLAX7Oy3G5keyHTTdO0msnks=";
+          aarch64-darwin = "sha256-mEH4QwsISt8OhBJ+OJt2jMb75OTNzyvK/6YymATf4KQ=";
+          aarch64-linux = "sha256-2ontSBhkG8NiIcyAopSPRogUK2TtXyh+0N1CN4BuZcQ=";
+          x86_64-darwin = "sha256-a1cNDUVxBI8WD2P9bXY0cEj8EJKSRNGMzLmksz+NBSw=";
+          x86_64-linux = "sha256-W9cG+JzU0NVZNpcQaik/sQZPJMAZGQ3/Wl0+5qWodRk=";
         }
         .${stdenv.hostPlatform.system};
       outputHashAlgo = "sha256";
