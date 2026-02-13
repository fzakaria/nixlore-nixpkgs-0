From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.specfile: 0.38.0 -> 0.39.0
Date: Fri, 13 Feb 2026 10:24:31 +0000
Message-ID: <490068.patch.5237df5eba5b@nixpkgs.nixlore.dev>
In-Reply-To: <490068@nixpkgs.nixlore.dev>
References: <490068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490068/commits/5237df5eba5b41ba7b5ffa785cece14f52e4f493
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/packit/specfile/compare/0.38.0...0.39.0

Changelog: https://github.com/packit/specfile/blob/0.39.0/CHANGELOG.md
---
 pkgs/development/python-modules/specfile/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/specfile/default.nix b/pkgs/development/python-modules/specfile/default.nix
index e17d9f361951..d935ff3fac65 100644
--- a/pkgs/development/python-modules/specfile/default.nix
+++ b/pkgs/development/python-modules/specfile/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "specfile";
-  version = "0.38.0";
+  version = "0.39.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "packit";
     repo = "specfile";
     tag = finalAttrs.version;
-    hash = "sha256-cqHQIzgxfWHSDIIx72RIwt0o3MEJHXRzMNSgQ0VCWms=";
+    hash = "sha256-CVzGdfsJeWqC3SwQZX2lCIefEFdSp+Xep/Kqw1dGrrc=";
   };
 
   build-system = [
