From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.django-bootstrap4: update uv-build.patch
Date: Wed, 15 Oct 2025 16:29:46 +0000
Message-ID: <452307.patch.b67916e35451@nixpkgs.nixlore.dev>
In-Reply-To: <452307@nixpkgs.nixlore.dev>
References: <452307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452307/commits/b67916e3545147b05d71780c8d20130f76ebd59f
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-bootstrap4/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-bootstrap4/default.nix b/pkgs/development/python-modules/django-bootstrap4/default.nix
index 348ae60e5095..151aaea4894d 100644
--- a/pkgs/development/python-modules/django-bootstrap4/default.nix
+++ b/pkgs/development/python-modules/django-bootstrap4/default.nix
@@ -31,10 +31,9 @@ buildPythonPackage rec {
   };
 
   patches = [
-    # https://github.com/zostera/django-bootstrap4/pull/826
     (fetchpatch2 {
       name = "uv-build.patch";
-      url = "https://github.com/Prince213/django-bootstrap4/commit/e3e6b7cc6720568177d37ff0998007c84c294c5a.patch?full_index=1";
+      url = "https://github.com/zostera/django-bootstrap4/commit/09b14bc9b70e7da92200c4bc014e2d3c597f0ea6.patch?full_index=1";
       hash = "sha256-ZW9y8n0ZCOP37EoP32e7ue6h93KgGw1pW8Q1Q8IuNk8=";
     })
   ];
