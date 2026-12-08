From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-continuwuity: 26.11.0 -> 26.11.1
Date: Tue, 08 Dec 2026 01:30:52 +0000
Message-ID: <599044.patch.884850dc51ef@nixpkgs.nixlore.dev>
In-Reply-To: <599044@nixpkgs.nixlore.dev>
References: <599044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599044/commits/884850dc51efbca526084d7197e5f4be9238e79d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8b6106a69331a1e056c13b48e6fc399e572cb472)
---
 pkgs/by-name/ma/matrix-continuwuity/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/matrix-continuwuity/package.nix b/pkgs/by-name/ma/matrix-continuwuity/package.nix
index b878fb3f29fa..49fa27b880f2 100644
--- a/pkgs/by-name/ma/matrix-continuwuity/package.nix
+++ b/pkgs/by-name/ma/matrix-continuwuity/package.nix
@@ -17,17 +17,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "matrix-continuwuity";
-  version = "26.11.0";
+  version = "26.11.1";
 
   src = fetchFromGitea {
     domain = "forgejo.ellis.link";
     owner = "continuwuation";
     repo = "continuwuity";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MAPbQ+SKOIgDT7RQAVlhXSxX8/RhoZVs/CIpB9JdbKU=";
+    hash = "sha256-PLWzKJOYW1p9UcGWM8sxf2F7H7TIsIbz8ZKmB2f7yV8=";
   };
 
-  cargoHash = "sha256-PBgDIyDM4kYk/Ni0yoXfN6rxHCBWbRYU+7VyXnmFKhE=";
+  cargoHash = "sha256-QWzK8vHioKoDGaaKpbiyzZHAp30aXZXIRYJw/or72+U=";
 
   nativeBuildInputs = [
     pkg-config
