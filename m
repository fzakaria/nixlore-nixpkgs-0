From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.ssdeep: enable __structuredAttrs
Date: Wed, 10 Jun 2026 17:17:24 +0000
Message-ID: <530432.patch.65bd39074d5c@nixpkgs.nixlore.dev>
In-Reply-To: <530432@nixpkgs.nixlore.dev>
References: <530432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530432/commits/65bd39074d5cc774cef8a909d2c627115ca243c2
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ssdeep/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/ssdeep/default.nix b/pkgs/development/python-modules/ssdeep/default.nix
index 76e3f565290b..5a06c9db8569 100644
--- a/pkgs/development/python-modules/ssdeep/default.nix
+++ b/pkgs/development/python-modules/ssdeep/default.nix
@@ -13,6 +13,8 @@ buildPythonPackage (finalAttrs: {
   version = "3.4.1";
   format = "setuptools";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "DinoTools";
     repo = "python-ssdeep";
