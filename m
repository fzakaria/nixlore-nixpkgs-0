From: "Simonas Kazlauskas" <github@kazlauskas.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] Update pkgs/by-name/op/openvino/package.nix
Date: Sun, 02 Nov 2025 09:40:42 +0000
Message-ID: <457745.patch.e6a3d1551045@nixpkgs.nixlore.dev>
In-Reply-To: <457745@nixpkgs.nixlore.dev>
References: <457745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457745/commits/e6a3d15510456e4bfd44fa14b8751b498dab1856
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: winston <hey@winston.sh>
---
 pkgs/by-name/op/openvino/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openvino/package.nix b/pkgs/by-name/op/openvino/package.nix
index 1b343c764e8f..80d759c565f4 100644
--- a/pkgs/by-name/op/openvino/package.nix
+++ b/pkgs/by-name/op/openvino/package.nix
@@ -190,7 +190,7 @@ stdenv.mkDerivation rec {
 
     substituteInPlace $dev/lib/pkgconfig/openvino.pc \
       --replace-fail "include_prefix=\''${prefix}/" "include_prefix=" \
-      --replace-fail "exec_prefix=\''${prefix}/" "exec_prefix="}
+      --replace-fail "exec_prefix=\''${prefix}/" "exec_prefix="
   '';
 
   meta = with lib; {
