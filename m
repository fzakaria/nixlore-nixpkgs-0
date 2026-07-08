From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.telegraph: enable __structuredAttrs
Date: Wed, 08 Jul 2026 14:26:53 +0000
Message-ID: <539630.patch.fcb45ff01f9a@nixpkgs.nixlore.dev>
In-Reply-To: <539630@nixpkgs.nixlore.dev>
References: <539630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539630/commits/fcb45ff01f9a9947ca9bfee0fc207198dd059cef
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/telegraph/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/telegraph/default.nix b/pkgs/development/python-modules/telegraph/default.nix
index 31329028ff37..6785f0ced295 100644
--- a/pkgs/development/python-modules/telegraph/default.nix
+++ b/pkgs/development/python-modules/telegraph/default.nix
@@ -12,6 +12,8 @@ buildPythonPackage (finalAttrs: {
   version = "2.2.0";
   format = "setuptools";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     repo = "telegraph";
     owner = "python273";
