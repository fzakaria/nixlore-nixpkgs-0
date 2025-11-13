From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vsc-leetcode-cli: unbreak
Date: Thu, 13 Nov 2025 13:46:25 +0000
Message-ID: <461250.patch.be15276c9339@nixpkgs.nixlore.dev>
In-Reply-To: <461250@nixpkgs.nixlore.dev>
References: <461250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461250/commits/be15276c9339679a83284c4a2a1520a3b8b8208f
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vs/vsc-leetcode-cli/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/vs/vsc-leetcode-cli/package.nix b/pkgs/by-name/vs/vsc-leetcode-cli/package.nix
index 8427013f45b2..cdbfdfd4d512 100644
--- a/pkgs/by-name/vs/vsc-leetcode-cli/package.nix
+++ b/pkgs/by-name/vs/vsc-leetcode-cli/package.nix
@@ -19,6 +19,8 @@ buildNpmPackage {
 
   dontNpmBuild = true;
 
+  dontCheckForBrokenSymlinks = true;
+
   meta = with lib; {
     description = "CLI tool for leetcode.com";
     homepage = "https://github.com/leetcode-tools/leetcode-cli";
