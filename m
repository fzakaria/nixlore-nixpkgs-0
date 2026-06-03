From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lufus: 1.0.0b1.1 -> 1.0.0-stable-testing
Date: Wed, 03 Jun 2026 03:51:50 +0000
Message-ID: <527394.patch.a868ac324b3c@nixpkgs.nixlore.dev>
In-Reply-To: <527394@nixpkgs.nixlore.dev>
References: <527394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527394/commits/a868ac324b3c5e81261fb8117c8bcc0b760837b2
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
