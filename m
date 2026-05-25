From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lufus: 1.0.0b1.1 -> 1.0.0-stable-testing
Date: Mon, 25 May 2026 04:59:25 +0000
Message-ID: <523886.patch.3d89812e1d98@nixpkgs.nixlore.dev>
In-Reply-To: <523886@nixpkgs.nixlore.dev>
References: <523886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523886/commits/3d89812e1d98c75471691899f34a4d63d5cc2d07
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lufus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lu/lufus/package.nix b/pkgs/by-name/lu/lufus/package.nix
index 49bc9654bf62..6fbffe01f399 100644
--- a/pkgs/by-name/lu/lufus/package.nix
+++ b/pkgs/by-name/lu/lufus/package.nix
@@ -8,13 +8,13 @@
 }:
 python313Packages.buildPythonApplication (finalAttrs: {
   pname = "lufus";
-  version = "1.0.0b1.1";
+  version = "1.0.0-stable-testing";
 
   src = fetchFromGitHub {
     owner = "Hogjects";
     repo = "Lufus";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-3i0CnhGvLTXutz8CQoH5q4PwZ23lAwnUo8H5TRJx+KE=";
+    sha256 = "sha256-1nfEqKbrsJS+wfJLn1qfpivAXutp04J53HtxBchhC18=";
   };
 
   propagatedBuildInputs = with python313Packages; [
