From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-cachalot: 2.9.0 -> 2.9.1
Date: Sun, 16 Aug 2026 08:01:27 +0000
Message-ID: <553250.patch.fe49e611d397@nixpkgs.nixlore.dev>
In-Reply-To: <553250@nixpkgs.nixlore.dev>
References: <553250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553250/commits/fe49e611d397a5fec9feb10d3f7be7e5471996a5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-cachalot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-cachalot/default.nix b/pkgs/development/python-modules/django-cachalot/default.nix
index 73ba6fce519f..80c077a3ef13 100644
--- a/pkgs/development/python-modules/django-cachalot/default.nix
+++ b/pkgs/development/python-modules/django-cachalot/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage rec {
   pname = "django-cachalot";
-  version = "2.9.0";
+  version = "2.9.1";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "noripyt";
     repo = "django-cachalot";
     tag = "v${version}";
-    hash = "sha256-oCeMta6Bm+3BUu81huirGV9tMhSAYFjbV2vedghznyM=";
+    hash = "sha256-s3TKk8YxWQviXpG/gH6o10hFDJFhJzKSL218REPcg5A=";
   };
 
   patches = [
