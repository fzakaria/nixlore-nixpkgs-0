From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-xbox: 0.2.1 -> 0.2.2
Date: Mon, 14 Sep 2026 03:09:21 +0000
Message-ID: <563076.patch.8a830a74bb84@nixpkgs.nixlore.dev>
In-Reply-To: <563076@nixpkgs.nixlore.dev>
References: <563076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563076/commits/8a830a74bb843eeb5c870a578a8c1c84bcb9eb53
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-xbox/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-xbox/default.nix b/pkgs/development/python-modules/python-xbox/default.nix
index 2dad65c54821..c8b8d2e97153 100644
--- a/pkgs/development/python-modules/python-xbox/default.nix
+++ b/pkgs/development/python-modules/python-xbox/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "python-xbox";
-  version = "0.2.1";
+  version = "0.2.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tr4nt0r";
     repo = "python-xbox";
     tag = "v${version}";
-    hash = "sha256-zI0eFbIw1BL1MsBle1hMs8WuBaN3FHJMgPSlZ2aOjBo=";
+    hash = "sha256-hYkxoypKqG+UtATplR3j5aSpGxsyyXGsINlYHBMlBvw=";
   };
 
   build-system = [
