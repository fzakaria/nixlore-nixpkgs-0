From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.pylacrosse: enable __structuredAttrs
Date: Wed, 08 Jul 2026 15:25:26 +0000
Message-ID: <539643.patch.2544d4d0fe57@nixpkgs.nixlore.dev>
In-Reply-To: <539643@nixpkgs.nixlore.dev>
References: <539643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539643/commits/2544d4d0fe571682d34678b6d2f8974441aa8c81
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylacrosse/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pylacrosse/default.nix b/pkgs/development/python-modules/pylacrosse/default.nix
index efe2d7d7722d..9f9e19509009 100644
--- a/pkgs/development/python-modules/pylacrosse/default.nix
+++ b/pkgs/development/python-modules/pylacrosse/default.nix
@@ -12,6 +12,8 @@ buildPythonPackage (finalAttrs: {
   version = "0.5";
   format = "setuptools";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "hthiery";
     repo = "python-lacrosse";
