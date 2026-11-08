From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/59] python3Packages.pygame-original: remove redundant __structuredAttrs
Date: Sun, 08 Nov 2026 00:22:56 +0000
Message-ID: <584769.patch.bd30aeba10d7@nixpkgs.nixlore.dev>
In-Reply-To: <584769@nixpkgs.nixlore.dev>
References: <584769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584769/commits/bd30aeba10d7f8d147d70e83d0255b1950c09510
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pygame-original/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/pygame-original/default.nix b/pkgs/development/python-modules/pygame-original/default.nix
index 1ec5883c2bab..893e4f32385f 100644
--- a/pkgs/development/python-modules/pygame-original/default.nix
+++ b/pkgs/development/python-modules/pygame-original/default.nix
@@ -31,7 +31,6 @@ buildPythonPackage (finalAttrs: {
   pname = "pygame";
   version = "2.6.1";
   pyproject = true;
-  __structuredAttrs = true;
 
   # https://github.com/NixOS/nixpkgs/pull/475917
   disabled = pythonAtLeast "3.14";
