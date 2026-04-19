From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] python3Packages.distrax: enable __structuredAttrs
Date: Sun, 19 Apr 2026 21:24:40 +0000
Message-ID: <511567.patch.d1c8f9b6739f@nixpkgs.nixlore.dev>
In-Reply-To: <511567@nixpkgs.nixlore.dev>
References: <511567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511567/commits/d1c8f9b6739fd1a7cf512646e07331e45a6d74d6
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/google-deepmind/distrax/compare/v0.1.7...v0.1.8

Changelog:
https://github.com/google-deepmind/distrax/releases/tag/v0.1.8
---
 pkgs/development/python-modules/distrax/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/distrax/default.nix b/pkgs/development/python-modules/distrax/default.nix
index b438f69eebec..8f6cf0d383cb 100644
--- a/pkgs/development/python-modules/distrax/default.nix
+++ b/pkgs/development/python-modules/distrax/default.nix
@@ -24,6 +24,7 @@ buildPythonPackage (finalAttrs: {
   pname = "distrax";
   version = "0.1.8";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "google-deepmind";
