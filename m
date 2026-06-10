From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.nptyping: enable __structuredAttrs
Date: Wed, 10 Jun 2026 14:07:31 +0000
Message-ID: <530377.patch.42ff000fc128@nixpkgs.nixlore.dev>
In-Reply-To: <530377@nixpkgs.nixlore.dev>
References: <530377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530377/commits/42ff000fc12863b5bd1bec30310d12d469730d72
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nptyping/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/nptyping/default.nix b/pkgs/development/python-modules/nptyping/default.nix
index ad055fa719d0..1038976a57b1 100644
--- a/pkgs/development/python-modules/nptyping/default.nix
+++ b/pkgs/development/python-modules/nptyping/default.nix
@@ -15,6 +15,8 @@ buildPythonPackage (finalAttrs: {
   version = "2.5.0";
   format = "setuptools";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "ramonhagenaars";
     repo = "nptyping";
