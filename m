From: "Sunny G" <sunny.gonna@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] urbit: 3.5 -> 4.2
Date: Sat, 14 Feb 2026 14:44:44 +0000
Message-ID: <490409.patch.8c20043be49d@nixpkgs.nixlore.dev>
In-Reply-To: <490409@nixpkgs.nixlore.dev>
References: <490409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490409/commits/8c20043be49db1b765f7d48c1a7b1871335f1f5c
X-GitHub-Login: sunny-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ur/urbit/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ur/urbit/package.nix b/pkgs/by-name/ur/urbit/package.nix
index 5a7abb39af92..79cfcd46eb79 100644
--- a/pkgs/by-name/ur/urbit/package.nix
+++ b/pkgs/by-name/ur/urbit/package.nix
@@ -11,16 +11,16 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "urbit";
-  version = "3.5";
+  version = "4.2";
 
   src = fetchzip {
     url = "https://github.com/urbit/vere/releases/download/vere-v${finalAttrs.version}/${platform}.tgz";
     sha256 =
       {
-        x86_64-linux = "sha256-eB80GuyNuVZbBsyNnek8UCtquZbNt5G4Co7IKqq7aeI=";
-        aarch64-linux = "sha256-imbzAsjjznLuxee9mWXpsG/dKEJxdEOTw+JFc4DbQ2Q=";
-        x86_64-darwin = "sha256-0c1ewdrVsfSUivrcLwVuxZdcyrOAKXF7P9W+B7o5aNU=";
-        aarch64-darwin = "sha256-j8PJ04zRz2sZdpetLyzwRasj0CkiRGY+GvzWXG90IaE=";
+        x86_64-linux = "sha256-UfQJgN1aMMzO1BRm8PZSrIX8EwdQAb4YVB/8tXouM1k=";
+        aarch64-linux = "sha256-4jXOnTJ8mjotRFMNpwDEAM4ZcQ71IKcRBEj9tjm4iJU=";
+        x86_64-darwin = "sha256-/dkUVj8rkpQUpAuvs5ZsqVHVlhLAPp7yd6MUN+mqn8Y=";
+        aarch64-darwin = "sha256-PTlYe5ryx5A0cSHSzbIT/Ux44eZYvt5y/edQP329/54=";
       }
       .${stdenv.hostPlatform.system} or (throw "unsupported system ${stdenv.hostPlatform.system}");
   };
