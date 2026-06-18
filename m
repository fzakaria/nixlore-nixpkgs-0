From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.python-decouple: enable __structuredAttrs
Date: Thu, 18 Jun 2026 14:49:33 +0000
Message-ID: <533001.patch.0c367d16d96e@nixpkgs.nixlore.dev>
In-Reply-To: <533001@nixpkgs.nixlore.dev>
References: <533001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533001/commits/0c367d16d96e449733a1156a609fa738a57f8c6c
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-decouple/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/python-decouple/default.nix b/pkgs/development/python-modules/python-decouple/default.nix
index 0507b440d23a..d60a00516be7 100644
--- a/pkgs/development/python-modules/python-decouple/default.nix
+++ b/pkgs/development/python-modules/python-decouple/default.nix
@@ -11,6 +11,8 @@ buildPythonPackage (finalAttrs: {
   version = "3.8";
   format = "setuptools";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "HBNetwork";
     repo = "python-decouple";
