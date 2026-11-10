From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] python3Packages.mock-django: remove defelo from maintainers
Date: Tue, 10 Nov 2026 16:46:21 +0000
Message-ID: <586244.patch.a6700dc57bdc@nixpkgs.nixlore.dev>
In-Reply-To: <586244@nixpkgs.nixlore.dev>
References: <586244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586244/commits/a6700dc57bdc259ce38a1a8b2dac17fe3445e774
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mock-django/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mock-django/default.nix b/pkgs/development/python-modules/mock-django/default.nix
index 6101b1d71339..990e56eb2b28 100644
--- a/pkgs/development/python-modules/mock-django/default.nix
+++ b/pkgs/development/python-modules/mock-django/default.nix
@@ -37,6 +37,6 @@ buildPythonPackage {
     description = "Simple library for mocking certain Django behavior, such as the ORM";
     homepage = "https://github.com/dcramer/mock-django";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ defelo ];
+    maintainers = [ ];
   };
 }
