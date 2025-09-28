From: "Moritz Hedtke" <Moritz.Hedtke@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/26] further progress
Date: Sun, 28 Sep 2025 16:08:13 +0000
Message-ID: <446934.patch.d5d3239b3144@nixpkgs.nixlore.dev>
In-Reply-To: <446934@nixpkgs.nixlore.dev>
References: <446934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446934/commits/d5d3239b314455e25dc1d3f41f514a5b1d18db5d
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ponytail/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/ponytail/default.nix b/pkgs/development/python-modules/ponytail/default.nix
index 820003c06203..f26f4574a8a8 100644
--- a/pkgs/development/python-modules/ponytail/default.nix
+++ b/pkgs/development/python-modules/ponytail/default.nix
@@ -50,6 +50,10 @@ build-backend = "setuptools.build_meta"
 
     ' >> pyproject.toml
     cat pyproject.toml
+    ls -R
+    mkdir ponytail
+    mv ponytail.py ponytail/ponytail.py
+    mv __init__.py ponytail/__init__.py
   '';
 
   build-system = [
