From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zmate: 0.3.1 -> 0.3.2
Date: Wed, 09 Sep 2026 10:59:17 +0000
Message-ID: <561563.patch.9c7b2f71025a@nixpkgs.nixlore.dev>
In-Reply-To: <561563@nixpkgs.nixlore.dev>
References: <561563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561563/commits/9c7b2f71025a1fdc211b0608962726693ed9c23a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zm/zmate/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/zm/zmate/package.nix b/pkgs/by-name/zm/zmate/package.nix
index 1f0d98e49a49..88176b25200f 100644
--- a/pkgs/by-name/zm/zmate/package.nix
+++ b/pkgs/by-name/zm/zmate/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "zmate";
-  version = "0.3.1";
+  version = "0.3.2";
 
   src = fetchFromGitHub {
     owner = "ziinaio";
     repo = "zmate";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7RDcRu41zyYIEwQ3wghesTbGAp6sqe44/sFZTzMqpNA=";
+    hash = "sha256-NQIHnFyQvRVQxCHBEgSxCMa91d6qeMUe+i8zxB5aO1Q=";
   };
 
-  vendorHash = "sha256-o4RQ2feBP/qt7iv8jUb1zyHJzurjqh+dW3W5qjEuO1o=";
+  vendorHash = "sha256-yT96OL0hUAU6uBR5Du2p2vSG6q9wjWlP5QBOhGk+Xl4=";
 
   nativeBuildInputs = [ makeWrapper ];
   postFixup = ''
