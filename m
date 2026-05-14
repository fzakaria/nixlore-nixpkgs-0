From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zeekscript: 1.3.4 -> 1.3.6
Date: Thu, 14 May 2026 07:54:02 +0000
Message-ID: <520041.patch.07ab328c3fbc@nixpkgs.nixlore.dev>
In-Reply-To: <520041@nixpkgs.nixlore.dev>
References: <520041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520041/commits/07ab328c3fbc0ccc18b337adf4a7b2eeb37ae42d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/zeek/zeekscript/blob/refs/tags/v1.3.6/CHANGES
---
 pkgs/by-name/ze/zeekscript/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ze/zeekscript/package.nix b/pkgs/by-name/ze/zeekscript/package.nix
index 2520ca747d89..39b277df9777 100644
--- a/pkgs/by-name/ze/zeekscript/package.nix
+++ b/pkgs/by-name/ze/zeekscript/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "zeekscript";
-  version = "1.3.4";
+  version = "1.3.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zeek";
     repo = "zeekscript";
     tag = "v${version}";
-    hash = "sha256-icc5mMhl/MK0+0fLYJG07wqWaKKX2QFcpD1IIvdmASw=";
+    hash = "sha256-yky9w1G4e/dfzOGHXqKGxRgD8Uw9X8oJDjT4avJ9wKM=";
   };
 
   build-system = with python3.pkgs; [ setuptools ];
