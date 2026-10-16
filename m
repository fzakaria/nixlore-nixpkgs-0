From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ssh-mitm: 6.0.0 -> 6.0.1
Date: Fri, 16 Oct 2026 16:21:46 +0000
Message-ID: <574894.patch.33a6292c49a3@nixpkgs.nixlore.dev>
In-Reply-To: <574894@nixpkgs.nixlore.dev>
References: <574894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574894/commits/33a6292c49a3381b1ad5a8b460600e1e241c13ee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/ssh-mitm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ss/ssh-mitm/package.nix b/pkgs/by-name/ss/ssh-mitm/package.nix
index b88c0daa6ebc..08d2533316d9 100644
--- a/pkgs/by-name/ss/ssh-mitm/package.nix
+++ b/pkgs/by-name/ss/ssh-mitm/package.nix
@@ -8,14 +8,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "ssh-mitm";
-  version = "6.0.0";
+  version = "6.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ssh-mitm";
     repo = "ssh-mitm";
     tag = finalAttrs.version;
-    hash = "sha256-fgvvqiQnuESpAvq70G6K8/tFG47QduG12rloufS4Xg8=";
+    hash = "sha256-ABzAXnyG77oCW6gzw67OJ/Amw7EHWM82Tsk+D6fFtpU=";
   };
 
   postPatch = ''
