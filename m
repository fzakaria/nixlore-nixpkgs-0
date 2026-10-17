From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/49] python3Packages.cupti-python: remove redundant structuredAttrs
Date: Sat, 17 Oct 2026 12:31:23 +0000
Message-ID: <575230.patch.112a3f7d51b8@nixpkgs.nixlore.dev>
In-Reply-To: <575230@nixpkgs.nixlore.dev>
References: <575230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575230/commits/112a3f7d51b88f980a02d8f389554bc452276f75
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cupti-python/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/cupti-python/default.nix b/pkgs/development/python-modules/cupti-python/default.nix
index a876031c9308..f7381b0f012d 100644
--- a/pkgs/development/python-modules/cupti-python/default.nix
+++ b/pkgs/development/python-modules/cupti-python/default.nix
@@ -65,7 +65,6 @@ buildPythonPackage (finalAttrs: {
   pname = "cupti-python";
   inherit version;
   format = "wheel";
-  __structuredAttrs = true;
 
   src = srcs.${srcKey} or (throw "cupti-python: no wheel for ${srcKey}");
 
