From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/22] python3Packages.hatch-babel: comment out changelog
Date: Sun, 03 May 2026 19:00:15 +0000
Message-ID: <516195.patch.431edb77dbb2@nixpkgs.nixlore.dev>
In-Reply-To: <516195@nixpkgs.nixlore.dev>
References: <516195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516195/commits/431edb77dbb24ee5c5844b2df8c75ab14f89e612
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the upstream for some reason keeps filename versioned and forgot to bump
it on the 0.1.2 release
---
 pkgs/development/python-modules/hatch-babel/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/hatch-babel/default.nix b/pkgs/development/python-modules/hatch-babel/default.nix
index 83500ad98b66..97ec67da9952 100644
--- a/pkgs/development/python-modules/hatch-babel/default.nix
+++ b/pkgs/development/python-modules/hatch-babel/default.nix
@@ -31,7 +31,7 @@ buildPythonPackage rec {
   meta = {
     description = "Hatch build-hook to compile Babel *.po files to *.mo files at build time";
     homepage = "https://github.com/NiklasRosenstein/hatch-babel";
-    changelog = "https://github.com/NiklasRosenstein/hatch-babel/blob/${src.tag}/.changelog/${src.tag}.toml";
+    # changelog = "https://github.com/NiklasRosenstein/hatch-babel/blob/${src.tag}/.changelog/${src.tag}.toml";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
