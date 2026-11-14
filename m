From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pyrosimple: relax python-box
Date: Sat, 14 Nov 2026 09:30:47 +0000
Message-ID: <588044.patch.4220342bbd9e@nixpkgs.nixlore.dev>
In-Reply-To: <588044@nixpkgs.nixlore.dev>
References: <588044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588044/commits/4220342bbd9e73f1df9d332c0ce5226dfd0af247
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyrosimple/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/py/pyrosimple/package.nix b/pkgs/by-name/py/pyrosimple/package.nix
index 5904135eacf4..4c7f9900c1fd 100644
--- a/pkgs/by-name/py/pyrosimple/package.nix
+++ b/pkgs/by-name/py/pyrosimple/package.nix
@@ -25,6 +25,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     "parsimonious"
     "prometheus-client"
     "python-daemon"
+    "python-box"
   ];
 
   nativeBuildInputs = with python3.pkgs; [
