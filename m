From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.airtouch5py: 0.4.0 -> 0.5.0
Date: Wed, 28 Oct 2026 13:34:43 +0000
Message-ID: <580057.patch.93566ee33b00@nixpkgs.nixlore.dev>
In-Reply-To: <580057@nixpkgs.nixlore.dev>
References: <580057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580057/commits/93566ee33b00784220b4b8181c63246d597f978d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/airtouch5py/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/airtouch5py/default.nix b/pkgs/development/python-modules/airtouch5py/default.nix
index f87985b80295..b073f8f67377 100644
--- a/pkgs/development/python-modules/airtouch5py/default.nix
+++ b/pkgs/development/python-modules/airtouch5py/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "airtouch5py";
-  version = "0.4.0";
+  version = "0.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "danzel";
     repo = "airtouch5py";
     tag = version;
-    hash = "sha256-SJ6AVUbdEy0nvpLe39dH/Wc//fDTf0dIvrvVQDUl5eI=";
+    hash = "sha256-genoMa9L6jMBDmC3Bq621hmAZMkjwjeKcZfdog2hQVY=";
   };
 
   build-system = [ poetry-core ];
