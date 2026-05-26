From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] radvd: 2.20 -> 2.21
Date: Tue, 26 May 2026 00:18:52 +0000
Message-ID: <524256.patch.e9181fae4e4b@nixpkgs.nixlore.dev>
In-Reply-To: <524256@nixpkgs.nixlore.dev>
References: <524256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524256/commits/e9181fae4e4bd0ed9b60f4d908e79c6c309a968a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/radvd-project/radvd/blob/refs/tags/v2.21/CHANGES

Fixes: CVE-2026-48715
(cherry picked from commit 161ac6ef6b5dc567dd47eb5ea6ac4fc7b3ee771f)
---
 pkgs/by-name/ra/radvd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/radvd/package.nix b/pkgs/by-name/ra/radvd/package.nix
index 68acad3af7f5..020ff1bb43c9 100644
--- a/pkgs/by-name/ra/radvd/package.nix
+++ b/pkgs/by-name/ra/radvd/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "radvd";
-  version = "2.20";
+  version = "2.21";
 
   src = fetchFromGitHub {
     owner = "radvd-project";
     repo = "radvd";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-s9KP6F6rSumuNDOV4rtE7I+o742al4hc3/dgNkpCCyQ=";
+    hash = "sha256-02ZoLJ8nCk531M6DkP3UIPXgWyOOl2X163ou0ezHwKE=";
   };
 
   nativeBuildInputs = [
