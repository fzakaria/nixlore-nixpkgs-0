From: "Phillip" <psusemiehl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] healthchecks: updated django-version to django_6
Date: Sun, 08 Mar 2026 17:48:37 +0000
Message-ID: <497969.patch.a030ed6d8b45@nixpkgs.nixlore.dev>
In-Reply-To: <497969@nixpkgs.nixlore.dev>
References: <497969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497969/commits/a030ed6d8b4519e013da64ae955ff04898bc42ae
X-GitHub-Login: backspace-phill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/healthchecks/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/he/healthchecks/package.nix b/pkgs/by-name/he/healthchecks/package.nix
index 3c72c1fede62..85658a0d8479 100644
--- a/pkgs/by-name/he/healthchecks/package.nix
+++ b/pkgs/by-name/he/healthchecks/package.nix
@@ -9,7 +9,7 @@ let
   py = python3.override {
     self = py;
     packageOverrides = final: prev: {
-      django = prev.django_5;
+      django = prev.django_6;
     };
   };
 in
