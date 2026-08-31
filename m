From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python3Packages.django-rq: 4.1.1 -> 4.2
Date: Mon, 31 Aug 2026 19:57:39 +0000
Message-ID: <558520.patch.5a549d293d05@nixpkgs.nixlore.dev>
In-Reply-To: <558520@nixpkgs.nixlore.dev>
References: <558520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558520/commits/5a549d293d05af7973d32a18afa6b1044de70933
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rq/django-rq/releases/tag/v4.2
---
 pkgs/development/python-modules/django-rq/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-rq/default.nix b/pkgs/development/python-modules/django-rq/default.nix
index 990743f247e0..a8a19743c0bc 100644
--- a/pkgs/development/python-modules/django-rq/default.nix
+++ b/pkgs/development/python-modules/django-rq/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "django-rq";
-  version = "4.1.1";
+  version = "4.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rq";
     repo = "django-rq";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pp8/7pMG4CHEe+jsmZ9euAV8eEMW0Hh4ecTTHnP6DiE=";
+    hash = "sha256-sd1qPPjr4MmS/74OIlmfNCVAJIVXLFC71cwn18n/wNk=";
   };
 
   build-system = [ hatchling ];
