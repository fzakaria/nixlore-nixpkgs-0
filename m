From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.textfsm: 2.1.0 -> 2.1.1
Date: Sun, 15 Nov 2026 03:27:08 +0000
Message-ID: <588456.patch.97936124bcd8@nixpkgs.nixlore.dev>
In-Reply-To: <588456@nixpkgs.nixlore.dev>
References: <588456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588456/commits/97936124bcd8cb20dde76065547caef82ecaa564
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/textfsm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/textfsm/default.nix b/pkgs/development/python-modules/textfsm/default.nix
index 13347eb047dd..49d8b91fe140 100644
--- a/pkgs/development/python-modules/textfsm/default.nix
+++ b/pkgs/development/python-modules/textfsm/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "textfsm";
-  version = "2.1.0";
+  version = "2.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "textfsm";
     tag = "v${version}";
-    hash = "sha256-ygVcDdT85mRN+qYfTZqraRVyp2JlLwwujBW1e/pPJNc=";
+    hash = "sha256-24jQQ3Y6v2G+bQLMGgL5dSK9nYjHLYpCqiyUgze7NKc=";
   };
 
   build-system = [ setuptools ];
