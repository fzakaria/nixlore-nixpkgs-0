From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.norfair: relax filterpy constraint
Date: Mon, 26 Oct 2026 23:08:23 +0000
Message-ID: <579429.patch.49822b83aab7@nixpkgs.nixlore.dev>
In-Reply-To: <579429@nixpkgs.nixlore.dev>
References: <579429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579429/commits/49822b83aab7a2559a21cca3453ee237d87cafc2
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/norfair/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/norfair/default.nix b/pkgs/development/python-modules/norfair/default.nix
index 3bcbed3fa316..bc3598aa3b73 100644
--- a/pkgs/development/python-modules/norfair/default.nix
+++ b/pkgs/development/python-modules/norfair/default.nix
@@ -28,6 +28,7 @@ buildPythonPackage rec {
   build-system = [ poetry-core ];
 
   pythonRelaxDeps = [
+    "filterpy"
     "numpy"
     "rich"
   ];
