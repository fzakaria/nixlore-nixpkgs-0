From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/59] python3Packages.django-embed-video: remove redundant __structuredAttrs
Date: Sun, 08 Nov 2026 00:22:33 +0000
Message-ID: <584769.patch.bf2d7ede21ec@nixpkgs.nixlore.dev>
In-Reply-To: <584769@nixpkgs.nixlore.dev>
References: <584769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584769/commits/bf2d7ede21ec8936ecb8d0a1bf4692a7ad80d3c5
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-embed-video/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/django-embed-video/default.nix b/pkgs/development/python-modules/django-embed-video/default.nix
index 772822d6d90f..01567615268a 100644
--- a/pkgs/development/python-modules/django-embed-video/default.nix
+++ b/pkgs/development/python-modules/django-embed-video/default.nix
@@ -15,7 +15,6 @@
 buildPythonPackage (finalAttrs: {
   pname = "django-embed-video";
   version = "1.4.11";
-  __structuredAttrs = true;
 
   pyproject = true;
 
