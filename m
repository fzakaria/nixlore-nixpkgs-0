From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-stdnum: 2.1 -> 2.2
Date: Tue, 06 Jan 2026 18:13:57 +0000
Message-ID: <477511.patch.786f6325ac85@nixpkgs.nixlore.dev>
In-Reply-To: <477511@nixpkgs.nixlore.dev>
References: <477511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477511/commits/786f6325ac855fc361ca04d1978c6fbc3317b283
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-stdnum/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-stdnum/default.nix b/pkgs/development/python-modules/python-stdnum/default.nix
index 9012e5567fea..97804d91c445 100644
--- a/pkgs/development/python-modules/python-stdnum/default.nix
+++ b/pkgs/development/python-modules/python-stdnum/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "python-stdnum";
-  version = "2.1";
+  version = "2.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "arthurdejong";
     repo = "python-stdnum";
     tag = version;
-    hash = "sha256-9m4tO9TX9lV4V3wTkMFDj0Mc+jl4bKsHM/adeF3cBTE=";
+    hash = "sha256-X/VmD9bgOfs58m4YtmIdsYI5B4T0a68Wiiq2Ae27A8w=";
   };
 
   build-system = [ setuptools ];
