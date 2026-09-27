From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lzbench: 2.3 -> 2.4
Date: Sun, 27 Sep 2026 19:47:22 +0000
Message-ID: <567616.patch.dbad51feb53f@nixpkgs.nixlore.dev>
In-Reply-To: <567616@nixpkgs.nixlore.dev>
References: <567616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567616/commits/dbad51feb53fea5dd7e0ff02854257b4ec92b49e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lz/lzbench/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lz/lzbench/package.nix b/pkgs/by-name/lz/lzbench/package.nix
index a7c99c250e69..fe824b33e180 100644
--- a/pkgs/by-name/lz/lzbench/package.nix
+++ b/pkgs/by-name/lz/lzbench/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lzbench";
-  version = "2.3";
+  version = "2.4";
 
   src = fetchFromGitHub {
     owner = "inikep";
     repo = "lzbench";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-/rRLD7lK8YGyx6dHxw5BPydf2YigZn/dF5NF2Q2Misg=";
+    sha256 = "sha256-3P0HqRlBVudvzqLSJihRsSD2ngA++NpfXC2o+Qf3Yqg=";
   };
 
   enableParallelBuilding = true;
