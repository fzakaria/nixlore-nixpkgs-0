From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] garage: add herbetom as maintainer
Date: Wed, 14 Oct 2026 23:21:19 +0000
Message-ID: <574190.patch.b2d7419610cc@nixpkgs.nixlore.dev>
In-Reply-To: <574190@nixpkgs.nixlore.dev>
References: <574190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574190/commits/b2d7419610cccf68a72b41cc935c99c665efd248
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 34a9648fb784ac60b39a6a749a0f989a577f45ab)
---
 pkgs/tools/filesystems/garage/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/filesystems/garage/default.nix b/pkgs/tools/filesystems/garage/default.nix
index c4cacafff5d4..83247dab10ca 100644
--- a/pkgs/tools/filesystems/garage/default.nix
+++ b/pkgs/tools/filesystems/garage/default.nix
@@ -107,6 +107,7 @@ let
           nickcao
           _0x4A6F
           teutat3s
+          herbetom
         ];
         knownVulnerabilities = (lib.optional eol "Garage version ${version} is EOL");
         inherit broken;
