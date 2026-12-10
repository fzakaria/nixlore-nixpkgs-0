From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octodns-providers.desec: 1.3.0 -> 1.4.0
Date: Thu, 10 Dec 2026 21:22:18 +0000
Message-ID: <600506.patch.1d8020b77b18@nixpkgs.nixlore.dev>
In-Reply-To: <600506@nixpkgs.nixlore.dev>
References: <600506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600506/commits/1d8020b77b181149f78210bc61e0d9dd3a973031
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210212218.XhEydUb-dm39dp9VUId0BKUEXGY7wXqk2s3arcVyZHg@z>

---
 pkgs/by-name/oc/octodns/providers/desec/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oc/octodns/providers/desec/package.nix b/pkgs/by-name/oc/octodns/providers/desec/package.nix
index 61c57b140ba9..a4105153ec26 100644
--- a/pkgs/by-name/oc/octodns/providers/desec/package.nix
+++ b/pkgs/by-name/oc/octodns/providers/desec/package.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "octodns-desec";
-  version = "1.3.0";
+  version = "1.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rootshell-labs";
     repo = "octodns-desec";
     tag = version;
-    hash = "sha256-tRviqrNkKYWj4a3EWCJEco8AnzFuRkvSCzZ1HrSye/I=";
+    hash = "sha256-rrwAH/hhednahT4e4iLUg9oqlyK3LE+iWE/XBnDVgsY=";
   };
 
   build-system = [
