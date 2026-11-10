From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/15] python3Packages.django-vtasks: remove defelo from maintainers
Date: Tue, 10 Nov 2026 16:46:20 +0000
Message-ID: <586244.patch.534b51354d3d@nixpkgs.nixlore.dev>
In-Reply-To: <586244@nixpkgs.nixlore.dev>
References: <586244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586244/commits/534b51354d3d6beccae2c58a353c1406a4736ee7
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-vtasks/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/django-vtasks/default.nix b/pkgs/development/python-modules/django-vtasks/default.nix
index 56c1edffa678..14612190ad37 100644
--- a/pkgs/development/python-modules/django-vtasks/default.nix
+++ b/pkgs/development/python-modules/django-vtasks/default.nix
@@ -83,7 +83,6 @@ buildPythonPackage rec {
     changelog = "https://gitlab.com/glitchtip/django-vtasks/-/releases/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
-      defelo
       felbinger
     ];
     broken = lib.versionOlder (lib.versions.major django.version) "6";
