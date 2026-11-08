From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/59] python3Packages.pycuda: remove redundant __structuredAttrs
Date: Sun, 08 Nov 2026 00:22:55 +0000
Message-ID: <584769.patch.584f03cebf8a@nixpkgs.nixlore.dev>
In-Reply-To: <584769@nixpkgs.nixlore.dev>
References: <584769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584769/commits/584f03cebf8a4dbd06b6aebb44170045b966a1b7
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pycuda/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/pycuda/default.nix b/pkgs/development/python-modules/pycuda/default.nix
index a73f2f8d4487..8c502acbbff6 100644
--- a/pkgs/development/python-modules/pycuda/default.nix
+++ b/pkgs/development/python-modules/pycuda/default.nix
@@ -51,7 +51,6 @@ let
   );
 in
 buildPythonPackage.override { stdenv = backendStdenv; } (finalAttrs: {
-  __structuredAttrs = true;
 
   pname = "pycuda";
   version = "2026.1";
