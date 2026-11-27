From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-embed-video: 1.4.11 -> 1.5.0
Date: Fri, 27 Nov 2026 13:05:21 +0000
Message-ID: <594088.patch.ae1992e573e6@nixpkgs.nixlore.dev>
In-Reply-To: <594088@nixpkgs.nixlore.dev>
References: <594088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594088/commits/ae1992e573e671b081f3bfeee73bcdb8c220e8b1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/django-embed-video/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-embed-video/default.nix b/pkgs/development/python-modules/django-embed-video/default.nix
index 01567615268a..17b18196a2e4 100644
--- a/pkgs/development/python-modules/django-embed-video/default.nix
+++ b/pkgs/development/python-modules/django-embed-video/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "django-embed-video";
-  version = "1.4.11";
+  version = "1.5.0";
 
   pyproject = true;
 
@@ -33,7 +33,7 @@ buildPythonPackage (finalAttrs: {
     owner = "jazzband";
     repo = "django-embed-video";
     tag = finalAttrs.version;
-    hash = "sha256-aftT558x/ffbfotzPfmG2ByDBlvV4m36XD7WMzRIBXw=";
+    hash = "sha256-T9g3YMZFfn+NlbrBU/mroZ20NdAx5L8xRnxfQ1A4dM4=";
   };
 
   pythonImportsCheck = [ "embed_video" ];
