From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] ci/OWNERS: Drop entry for pkgs/applications/blockchains
Date: Sun, 07 Jun 2026 23:08:15 +0000
Message-ID: <529310.patch.ca029e48567c@nixpkgs.nixlore.dev>
In-Reply-To: <529310@nixpkgs.nixlore.dev>
References: <529310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529310/commits/ca029e48567c2a9f3357c6e595908ba0b4e27e88
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The subsequent two commits will remove the final packages from this directory.
---
 ci/OWNERS | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/ci/OWNERS b/ci/OWNERS
index 0b7d71bc4293..b4308633e403 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -402,9 +402,6 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
 /nixos/tests/docker-tools*                       @roberth @jhol
 /doc/build-helpers/images/dockertools.section.md @roberth @jhol
 
-# Blockchains
-/pkgs/applications/blockchains  @mmahut @RaghavSood
-
 # Go
 /doc/languages-frameworks/go.section.md @kalbasit @katexochen @Mic92
 /pkgs/build-support/go @kalbasit @katexochen @Mic92
