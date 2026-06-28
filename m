From: "Philip Johansson" <philip@phlipphlop.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qbit-manage: 4.8.1 -> 4.9.1
Date: Sun, 28 Jun 2026 05:21:38 +0000
Message-ID: <536205.patch.bb724dd15314@nixpkgs.nixlore.dev>
In-Reply-To: <536205@nixpkgs.nixlore.dev>
References: <536205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536205/commits/bb724dd153142874d1e7dfbbaf7ffb8c61845b69
X-GitHub-Login: flyingpeakock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qb/qbit-manage/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qb/qbit-manage/package.nix b/pkgs/by-name/qb/qbit-manage/package.nix
index fabd8b5bd30e..3ff0c4ba373c 100644
--- a/pkgs/by-name/qb/qbit-manage/package.nix
+++ b/pkgs/by-name/qb/qbit-manage/package.nix
@@ -7,13 +7,13 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "qbit-manage";
-  version = "4.8.1";
+  version = "4.9.1";
 
   src = fetchFromGitHub {
     owner = "StuffAnThings";
     repo = "qbit_manage";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-53G0iXFJHTHRo+cNLpJAXdAYJTyceDpZCpyeZLGyY88=";
+    hash = "sha256-iS6DiyPqRQo/NVczumZx06VYrWgCv+w9OK4jHDKE8PQ=";
   };
 
   pyproject = true;
