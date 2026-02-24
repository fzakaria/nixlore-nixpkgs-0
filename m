From: "Aaron Kaiser" <a_kaiser@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] healthchecks: update django dependency from django_5 to django_6
Date: Tue, 24 Feb 2026 11:06:02 +0000
Message-ID: <493625.patch.8436cc978564@nixpkgs.nixlore.dev>
In-Reply-To: <493625@nixpkgs.nixlore.dev>
References: <493625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493625/commits/8436cc978564fd08e57bd8eac9a461d1b9bc2bbc
X-GitHub-Login: Rixxc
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
