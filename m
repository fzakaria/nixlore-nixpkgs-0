From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildstream: 2.8.1 -> 2.8.2
Date: Thu, 03 Dec 2026 01:35:59 +0000
Message-ID: <596882.patch.a96faf35ae55@nixpkgs.nixlore.dev>
In-Reply-To: <596882@nixpkgs.nixlore.dev>
References: <596882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596882/commits/a96faf35ae558e871836f034731ed7db3ed8e16c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4796b513d50205b50ba40e729af98859013b71b0)
---
 pkgs/by-name/bu/buildstream/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/buildstream/package.nix b/pkgs/by-name/bu/buildstream/package.nix
index 16cd4db146ff..8bdd1206ebfa 100644
--- a/pkgs/by-name/bu/buildstream/package.nix
+++ b/pkgs/by-name/bu/buildstream/package.nix
@@ -25,14 +25,14 @@
 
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
