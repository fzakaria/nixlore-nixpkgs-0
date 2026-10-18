From: "Robert Sliwinski" <r@sliwi.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ansible-compat: Add robsliwi to maintainers
Date: Sun, 18 Oct 2026 17:24:05 +0000
Message-ID: <575672.patch.99207252c1c1@nixpkgs.nixlore.dev>
In-Reply-To: <575672@nixpkgs.nixlore.dev>
References: <575672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575672/commits/99207252c1c14910ecab20e62cd0628b0ab9594f
X-GitHub-Login: robsliwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stumbled across https://github.com/NixOS/nixpkgs/pull/575006 and the
poor package has no maintainer. Let's change it!
---
 pkgs/development/python-modules/ansible-compat/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ansible-compat/default.nix b/pkgs/development/python-modules/ansible-compat/default.nix
index dccaaee22f8a..6e06d9347f26 100644
--- a/pkgs/development/python-modules/ansible-compat/default.nix
+++ b/pkgs/development/python-modules/ansible-compat/default.nix
@@ -90,6 +90,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/ansible/ansible-compat";
     changelog = "https://github.com/ansible/ansible-compat/releases/tag/${src.tag}";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.robsliwi ];
   };
 }
