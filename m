From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.py-opendisplay: 7.16.0 -> 7.17.1
Date: Sun, 04 Oct 2026 19:35:53 +0000
Message-ID: <570252.patch.ac280ff26dad@nixpkgs.nixlore.dev>
In-Reply-To: <570252@nixpkgs.nixlore.dev>
References: <570252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570252/commits/ac280ff26dad300ff4dd11773c0ca32f97c7f6d8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/py-opendisplay/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/py-opendisplay/default.nix b/pkgs/development/python-modules/py-opendisplay/default.nix
index 5158e4b76dc3..02323fb5997b 100644
--- a/pkgs/development/python-modules/py-opendisplay/default.nix
+++ b/pkgs/development/python-modules/py-opendisplay/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "py-opendisplay";
-  version = "7.16.0";
+  version = "7.17.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "OpenDisplay";
     repo = "py-opendisplay";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-92b1Xp/rzH6XqnWz+z6/B0YUHCt8F8qIax4ECyR6PzA=";
+    hash = "sha256-V6KtUPN7WGnSduEmNW6mM1YBtkOH9SF64fTMpGwDd6U=";
   };
 
   build-system = [ hatchling ];
