From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.openrazer: 3.12.4 -> 3.12.5
Date: Sun, 29 Nov 2026 16:08:24 +0000
Message-ID: <595101.patch.75497790be76@nixpkgs.nixlore.dev>
In-Reply-To: <595101@nixpkgs.nixlore.dev>
References: <595101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595101/commits/75497790be769f8c0408211e1ad3f0138a85a1d8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/openrazer/common.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/openrazer/common.nix b/pkgs/development/python-modules/openrazer/common.nix
index 4c621b8b538f..2a81e62c2d7e 100644
--- a/pkgs/development/python-modules/openrazer/common.nix
+++ b/pkgs/development/python-modules/openrazer/common.nix
@@ -1,13 +1,13 @@
 { lib, fetchFromGitHub }:
 rec {
-  version = "3.12.4";
+  version = "3.12.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openrazer";
     repo = "openrazer";
     tag = "v${version}";
-    hash = "sha256-WgDYs0ehnzWlX/wvfur0UhFLbZv7jZ6FMybqDaFDuLg=";
+    hash = "sha256-c54ZMpL99wMlVIxcNryj6DZBFFWgOD1QZ9YkTLtl7kA=";
   };
 
   meta = {
