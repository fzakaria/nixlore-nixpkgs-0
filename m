From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] odhcpd: 0-unstable-2026-11-08 -> 0-unstable-2026-11-17
Date: Sun, 22 Nov 2026 00:55:03 +0000
Message-ID: <591538.patch.c1dae13eb7d7@nixpkgs.nixlore.dev>
In-Reply-To: <591538@nixpkgs.nixlore.dev>
References: <591538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591538/commits/c1dae13eb7d79cb9cae5d1ee17287e81c95e78a3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/od/odhcpd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/od/odhcpd/package.nix b/pkgs/by-name/od/odhcpd/package.nix
index 33d47060e5cf..254b94138e81 100644
--- a/pkgs/by-name/od/odhcpd/package.nix
+++ b/pkgs/by-name/od/odhcpd/package.nix
@@ -16,14 +16,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "odhcpd";
-  version = "0-unstable-2026-11-08";
+  version = "0-unstable-2026-11-17";
   __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchgit {
     url = "https://git.openwrt.org/project/odhcpd.git";
-    rev = "f97b5d335c513cedd5b81ef9f39bdc799de8f535";
-    hash = "sha256-0FzNElifbL/YRrprErROSSE9tpox/cSz3f9IXTLSmSk=";
+    rev = "4580970dabfb289de57fe5297c0be6f578bb30d2";
+    hash = "sha256-2T0Nnw84Dj37QK0NBsofcfYNzOeOcg5TUvZ2JxEP7RQ=";
   };
 
   nativeBuildInputs = [ cmake ];
