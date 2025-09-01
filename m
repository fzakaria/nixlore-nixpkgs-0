From: "ibizaman" <ibizaman@tiserbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wyoming-piper: relax constraint on regex dependency
Date: Mon, 01 Sep 2025 18:38:00 +0000
Message-ID: <439286.patch.2ad5124a6f2c@nixpkgs.nixlore.dev>
In-Reply-To: <439286@nixpkgs.nixlore.dev>
References: <439286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439286/commits/2ad5124a6f2c2764da1acabd0582b1a66e1c660a
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wy/wyoming-piper/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/wy/wyoming-piper/package.nix b/pkgs/by-name/wy/wyoming-piper/package.nix
index 28d417db6c5c..e32c5689a98c 100644
--- a/pkgs/by-name/wy/wyoming-piper/package.nix
+++ b/pkgs/by-name/wy/wyoming-piper/package.nix
@@ -21,6 +21,7 @@ python3Packages.buildPythonApplication rec {
   ];
 
   pythonRelaxDeps = [
+    "regex"
     "wyoming"
   ];
 
