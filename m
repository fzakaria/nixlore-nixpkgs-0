From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.frozendict: 2.4.7 -> 2.5.1
Date: Sat, 31 Oct 2026 19:57:05 +0000
Message-ID: <581514.patch.566c2b1d790c@nixpkgs.nixlore.dev>
In-Reply-To: <581514@nixpkgs.nixlore.dev>
References: <581514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581514/commits/566c2b1d790c856bbd31fd7f3f8bf0a3d49da7f6
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Marco-Sulla/python-frozendict/releases/tag/v2.5.1
Changelog: https://github.com/Marco-Sulla/python-frozendict/releases/tag/v2.5.0
---
 pkgs/development/python-modules/frozendict/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/frozendict/default.nix b/pkgs/development/python-modules/frozendict/default.nix
index 7a24e8288dc1..ab54bc6e7852 100644
--- a/pkgs/development/python-modules/frozendict/default.nix
+++ b/pkgs/development/python-modules/frozendict/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "frozendict";
-  version = "2.4.7";
+  version = "2.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Marco-Sulla";
     repo = "python-frozendict";
     tag = "v${version}";
-    hash = "sha256-ehx8X3jbKls/DVgCzWJ+nTX+m/Cdknnu/sjrAMxnJFo=";
+    hash = "sha256-oYrIhRh1E9EHzY2lyT1aIxO6JrAqtuZJt0GmqMolOH0=";
   };
 
   # build C version if it exists
