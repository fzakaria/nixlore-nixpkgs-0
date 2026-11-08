From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/59] python3Packages.better-optimize: remove redundant __structuredAttrs
Date: Sun, 08 Nov 2026 00:22:27 +0000
Message-ID: <584769.patch.594dbb628e2d@nixpkgs.nixlore.dev>
In-Reply-To: <584769@nixpkgs.nixlore.dev>
References: <584769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584769/commits/594dbb628e2da341ed940a2a15ecd2c57c5af9bf
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/better-optimize/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/better-optimize/default.nix b/pkgs/development/python-modules/better-optimize/default.nix
index bf60a89e119a..2e12271fa9bf 100644
--- a/pkgs/development/python-modules/better-optimize/default.nix
+++ b/pkgs/development/python-modules/better-optimize/default.nix
@@ -23,7 +23,6 @@ buildPythonPackage (finalAttrs: {
   pname = "better-optimize";
   version = "0.5.1";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "jessegrabowski";
