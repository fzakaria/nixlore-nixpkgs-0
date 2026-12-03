From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildstream: 2.8.1 -> 2.8.2
Date: Thu, 03 Dec 2026 01:36:07 +0000
Message-ID: <596883.patch.67f1cc0e0c50@nixpkgs.nixlore.dev>
In-Reply-To: <596883@nixpkgs.nixlore.dev>
References: <596883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596883/commits/67f1cc0e0c5060b56307c2bf0a4d948164bc7918
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4796b513d50205b50ba40e729af98859013b71b0)
---
 pkgs/by-name/bu/buildstream/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/buildstream/package.nix b/pkgs/by-name/bu/buildstream/package.nix
index a2d31205ff48..124e7abb273b 100644
--- a/pkgs/by-name/bu/buildstream/package.nix
+++ b/pkgs/by-name/bu/buildstream/package.nix
@@ -23,14 +23,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "buildstream";
-  version = "2.8.1";
+  version = "2.8.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "apache";
     repo = "buildstream";
     tag = finalAttrs.version;
-    hash = "sha256-i46AdbGk/xGZeyh6bxQd1J3L3EH/oIcjX9cJSDscfH0=";
+    hash = "sha256-gnT2n0IQDB/HEE4ZkPZxedJDhkon7oQebat7BH5vrro=";
   };
 
   build-system = with python3Packages; [
