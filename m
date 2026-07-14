From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lasuite-drive: fix build
Date: Tue, 14 Jul 2026 23:40:11 +0000
Message-ID: <541997.patch.58a662aa1d05@nixpkgs.nixlore.dev>
In-Reply-To: <541997@nixpkgs.nixlore.dev>
References: <541997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541997/commits/58a662aa1d05a91f943eb8f070154419e52152c9
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

v0.19.0 introduced a new dependency that was not added to the nix expression
---
 pkgs/by-name/la/lasuite-drive/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/la/lasuite-drive/package.nix b/pkgs/by-name/la/lasuite-drive/package.nix
index 9023f462b61f..24953084a2b8 100644
--- a/pkgs/by-name/la/lasuite-drive/package.nix
+++ b/pkgs/by-name/la/lasuite-drive/package.nix
@@ -94,6 +94,7 @@ python.pkgs.buildPythonApplication (finalAttrs: {
       sentry-sdk
       url-normalize
       whitenoise
+      zipstream-ng
     ]
     ++ celery.optional-dependencies.redis
     ++ django-storages.optional-dependencies.s3;
