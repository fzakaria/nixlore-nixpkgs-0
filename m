From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wayland-proxy-virtwl: 0-unstable-2026-09-04 -> 0-unstable-2026-10-08
Date: Mon, 12 Oct 2026 11:01:01 +0000
Message-ID: <573151.patch.53005ea5a89d@nixpkgs.nixlore.dev>
In-Reply-To: <573151@nixpkgs.nixlore.dev>
References: <573151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573151/commits/53005ea5a89da5a07f26b27055034003c621291f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wayland-proxy-virtwl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/wayland-proxy-virtwl/package.nix b/pkgs/by-name/wa/wayland-proxy-virtwl/package.nix
index dc9c1acc92ca..545a28678da8 100644
--- a/pkgs/by-name/wa/wayland-proxy-virtwl/package.nix
+++ b/pkgs/by-name/wa/wayland-proxy-virtwl/package.nix
@@ -9,13 +9,13 @@
 
 ocamlPackages.buildDunePackage {
   pname = "wayland-proxy-virtwl";
-  version = "0-unstable-2026-09-04";
+  version = "0-unstable-2026-10-08";
 
   src = fetchFromGitHub {
     owner = "talex5";
     repo = "wayland-proxy-virtwl";
-    rev = "aa515e518a9e0de117d3b77b7e9db91aea7dcfbc";
-    sha256 = "sha256-VIm6jr9SfACtCQjrmELy64wECpuTjxQ3WlTQBL64rXI=";
+    rev = "4123710fdbae57f8d5bc0d0ecce836680e8ead53";
+    sha256 = "sha256-3a8DG2GmXXifvngg37UrpQxkUWE0aJucItWwJu+evsQ=";
   };
 
   minimalOCamlVersion = "5.0";
