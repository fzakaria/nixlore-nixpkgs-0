From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] alerta: remove uneeded six dependency
Date: Sat, 02 May 2026 21:29:46 +0000
Message-ID: <515970.patch.50b467554165@nixpkgs.nixlore.dev>
In-Reply-To: <515970@nixpkgs.nixlore.dev>
References: <515970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515970/commits/50b467554165ae29979e0477de44283dd0c7795f
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alerta/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/al/alerta/package.nix b/pkgs/by-name/al/alerta/package.nix
index eec1b9d1c014..64012acfdc41 100644
--- a/pkgs/by-name/al/alerta/package.nix
+++ b/pkgs/by-name/al/alerta/package.nix
@@ -17,7 +17,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   build-system = with python3.pkgs; [ setuptools ];
 
   dependencies = with python3.pkgs; [
-    six
     click
     requests
     requests-hawk
