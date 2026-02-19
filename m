From: "Aaron Kaiser" <a_kaiser@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] healthchecks: update django dependency from django_5 to django_6
Date: Thu, 19 Feb 2026 20:18:52 +0000
Message-ID: <492231.patch.b93cf8f0fc9d@nixpkgs.nixlore.dev>
In-Reply-To: <492231@nixpkgs.nixlore.dev>
References: <492231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492231/commits/b93cf8f0fc9d58e8692405159d351c33689457a7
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
