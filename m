From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] svgcleaner: enable structuredAttrs
Date: Sat, 14 Nov 2026 20:26:26 +0000
Message-ID: <588333.patch.1702f93e4c29@nixpkgs.nixlore.dev>
In-Reply-To: <588333@nixpkgs.nixlore.dev>
References: <588333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588333/commits/1702f93e4c29b75c043311f0b1304e1d3b3bb8d6
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/svgcleaner/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sv/svgcleaner/package.nix b/pkgs/by-name/sv/svgcleaner/package.nix
index d03278e26e9c..dbff520663c3 100644
--- a/pkgs/by-name/sv/svgcleaner/package.nix
+++ b/pkgs/by-name/sv/svgcleaner/package.nix
@@ -8,6 +8,8 @@ rustPlatform.buildRustPackage {
   pname = "SVGCleaner";
   version = "0.9.5-unstable-2021-08-30";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "RazrFalcon";
     repo = "SVGCleaner";
