From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.exrex: 0.11.0 -> 0.12.0
Date: Thu, 30 Apr 2026 20:05:51 +0000
Message-ID: <515155.patch.2a03e56f47c5@nixpkgs.nixlore.dev>
In-Reply-To: <515155@nixpkgs.nixlore.dev>
References: <515155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515155/commits/2a03e56f47c52f4f648e94c55dffc409db328565
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/asciimoo/exrex/compare/239e4da37ff3a66d8b4b398d189299ae295594c3...239e4da37ff3a66d8b4b398d189299ae295594c3
---
 pkgs/development/python-modules/exrex/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/exrex/default.nix b/pkgs/development/python-modules/exrex/default.nix
index 9d65bf4a0717..a36d19da838e 100644
--- a/pkgs/development/python-modules/exrex/default.nix
+++ b/pkgs/development/python-modules/exrex/default.nix
@@ -7,7 +7,7 @@
 
 buildPythonPackage rec {
   pname = "exrex";
-  version = "0.11.0";
+  version = "0.12.0";
   pyproject = true;
 
   src = fetchFromGitHub {
