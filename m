From: "kenny" <theozuang@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Added myself as a maintainer for Rustnet
Date: Tue, 27 Jan 2026 21:36:09 +0000
Message-ID: <484518.patch.5b866571dfe2@nixpkgs.nixlore.dev>
In-Reply-To: <484518@nixpkgs.nixlore.dev>
References: <484518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484518/commits/5b866571dfe2f7327f13bf822e738b1302f9bdf7
X-GitHub-Login: 0x545a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/rustnet/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/rustnet/default.nix b/pkgs/applications/networking/rustnet/default.nix
index 01b6f59bda73..9b813354f3e4 100644
--- a/pkgs/applications/networking/rustnet/default.nix
+++ b/pkgs/applications/networking/rustnet/default.nix
@@ -27,6 +27,7 @@ pkgs.stdenv.mkDerivation rec {
 
   meta = with pkgs.lib; {
     description = "A cross-platform network monitoring terminal UI tool built with Rust.";
+    maintainers = [ "0x545a" ];
     license = lib.licenses.asl20;
     homepage = "https://github.com/domcyrus/rustnet";
     platforms = [ "x86_64-linux" ];
