From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.june-analytics-python: unstable-2022-07-26 -> 2.2.0
Date: Fri, 29 Aug 2025 21:13:30 +0000
Message-ID: <438390.patch.402d452b366d@nixpkgs.nixlore.dev>
In-Reply-To: <438390@nixpkgs.nixlore.dev>
References: <438390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438390/commits/402d452b366d3ce5ce62782f54bfd7f2cbe6e145
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/june-analytics-python/default.nix            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/june-analytics-python/default.nix b/pkgs/development/python-modules/june-analytics-python/default.nix
index 11866121c9bb..e4d8dd581b4d 100644
--- a/pkgs/development/python-modules/june-analytics-python/default.nix
+++ b/pkgs/development/python-modules/june-analytics-python/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage {
   pname = "june-analytics-python";
-  version = "unstable-2022-07-26";
+  version = "2.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
