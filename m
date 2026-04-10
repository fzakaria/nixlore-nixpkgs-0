From: "Code Instable" <68656923+code-instable@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] fix(pythonPackages.janim): meta.documentation is not a valid attribute
Date: Fri, 10 Apr 2026 18:23:42 +0000
Message-ID: <508707.patch.7f620ae09efa@nixpkgs.nixlore.dev>
In-Reply-To: <508707@nixpkgs.nixlore.dev>
References: <508707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508707/commits/7f620ae09efaccffb28c8d1d50167ae8dcbceecf
X-GitHub-Login: code-instable
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/janim/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/janim/default.nix b/pkgs/development/python-modules/janim/default.nix
index 0cec67c75a41..ab5afe077816 100644
--- a/pkgs/development/python-modules/janim/default.nix
+++ b/pkgs/development/python-modules/janim/default.nix
@@ -164,7 +164,6 @@ buildPythonPackage (finalAttrs: {
       of other rich features.  Inspired by manim (3Blue1Brown's animation engine).
     '';
     homepage = "https://github.com/jkjkil4/JAnim";
-    documentation = "https://janim.rtfd.io";
     changelog = "https://github.com/jkjkil4/JAnim/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
