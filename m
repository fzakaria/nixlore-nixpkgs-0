From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] glitchtip: use django-allauth headless-spec optional dependencies
Date: Tue, 26 Aug 2025 14:43:48 +0000
Message-ID: <437132.patch.a227b1497c03@nixpkgs.nixlore.dev>
In-Reply-To: <437132@nixpkgs.nixlore.dev>
References: <437132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437132/commits/a227b1497c03ef06ef0cdf5571f9b3690c0d1125
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f27ef634658e87e7a905b8800250334cd27b35d6)
---
 pkgs/by-name/gl/glitchtip/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gl/glitchtip/package.nix b/pkgs/by-name/gl/glitchtip/package.nix
index 83fe0368f370..9610f2277f3b 100644
--- a/pkgs/by-name/gl/glitchtip/package.nix
+++ b/pkgs/by-name/gl/glitchtip/package.nix
@@ -72,6 +72,7 @@ let
       whitenoise
     ]
     ++ celery.optional-dependencies.redis
+    ++ django-allauth.optional-dependencies.headless-spec
     ++ django-allauth.optional-dependencies.mfa
     ++ django-allauth.optional-dependencies.socialaccount
     ++ django-redis.optional-dependencies.hiredis
