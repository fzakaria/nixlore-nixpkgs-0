From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] canaille: 0.2.3 -> 0.2.4
Date: Mon, 13 Apr 2026 12:02:38 +0000
Message-ID: <509541.patch.98825dcbb6a8@nixpkgs.nixlore.dev>
In-Reply-To: <509541@nixpkgs.nixlore.dev>
References: <509541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509541/commits/98825dcbb6a82eb84136a796067dbd7c93001e8e
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/yaal/canaille/-/compare/0.2.3...0.2.4

Changelog: https://gitlab.com/yaal/canaille/-/blob/0.2.4/CHANGES.rst
---
 pkgs/by-name/ca/canaille/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/canaille/package.nix b/pkgs/by-name/ca/canaille/package.nix
index 1701a687fcb9..f3f04e511d0b 100644
--- a/pkgs/by-name/ca/canaille/package.nix
+++ b/pkgs/by-name/ca/canaille/package.nix
@@ -12,14 +12,14 @@ let
 in
 python.pkgs.buildPythonApplication rec {
   pname = "canaille";
-  version = "0.2.3";
+  version = "0.2.4";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "yaal";
     repo = "canaille";
     tag = version;
-    hash = "sha256-kBbkqoXyGO238EArwYyjO46Kk5SkfP31Dc51qglLmqQ=";
+    hash = "sha256-iCiQvB+wYpm/Cns63kjo2wVGnSbcQHWo3UJvi0xJf50=";
   };
 
   build-system = with python.pkgs; [
