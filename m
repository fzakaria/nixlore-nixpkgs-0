From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fedora-messaging: 3.9.1 -> 3.10.0
Date: Fri, 04 Dec 2026 22:08:41 +0000
Message-ID: <597689.patch.4b02e8b5e98d@nixpkgs.nixlore.dev>
In-Reply-To: <597689@nixpkgs.nixlore.dev>
References: <597689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597689/commits/4b02e8b5e98d3e235739a1ea6325e08d1f705b39
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fedora-messaging/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fedora-messaging/default.nix b/pkgs/development/python-modules/fedora-messaging/default.nix
index f99b64d524bb..4969f798dc10 100644
--- a/pkgs/development/python-modules/fedora-messaging/default.nix
+++ b/pkgs/development/python-modules/fedora-messaging/default.nix
@@ -28,14 +28,14 @@
 
 buildPythonPackage rec {
   pname = "fedora-messaging";
-  version = "3.9.1";
+  version = "3.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fedora-infra";
     repo = "fedora-messaging";
     tag = "v${version}";
-    hash = "sha256-384pvF/MgOReA52bfifa4Fuo79b9zUe+AK7vfIkFSf8=";
+    hash = "sha256-m87EYiau4ulViUBfcrDZyZmr7nVYnRxt7o9Z5DuV/6w=";
   };
 
   build-system = [ poetry-core ];
