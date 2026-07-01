From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] glitchtip: add missing dependency
Date: Wed, 01 Jul 2026 21:36:10 +0000
Message-ID: <537581.patch.694702a46924@nixpkgs.nixlore.dev>
In-Reply-To: <537581@nixpkgs.nixlore.dev>
References: <537581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537581/commits/694702a469246dbc2b641c4b7b29eea0b7cab035
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required since https://gitlab.com/glitchtip/glitchtip-backend/-/merge_requests/2343 which is contained in 6.1.7
I did not see any errors related to that, might be that it is just
indirectly drawn in somewhere.

(cherry picked from commit 9d24cd9b5f1f008d71f50519f9f5b75ff2db37dd)
---
 pkgs/by-name/gl/glitchtip/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gl/glitchtip/package.nix b/pkgs/by-name/gl/glitchtip/package.nix
index 194c96134d45..60e7ef7aae3a 100644
--- a/pkgs/by-name/gl/glitchtip/package.nix
+++ b/pkgs/by-name/gl/glitchtip/package.nix
@@ -29,6 +29,7 @@ let
       django
       django-allauth
       django-anymail
+      django-async-backend
       django-cors-headers
       django-environ
       django-extensions
