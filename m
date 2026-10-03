From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] garage: add herbetom as maintainer
Date: Sat, 03 Oct 2026 21:56:23 +0000
Message-ID: <569975.patch.34a9648fb784@nixpkgs.nixlore.dev>
In-Reply-To: <569975@nixpkgs.nixlore.dev>
References: <569975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569975/commits/34a9648fb784ac60b39a6a749a0f989a577f45ab
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/garage/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/filesystems/garage/default.nix b/pkgs/tools/filesystems/garage/default.nix
index 550c2ac6a847..c6285a42adc1 100644
--- a/pkgs/tools/filesystems/garage/default.nix
+++ b/pkgs/tools/filesystems/garage/default.nix
@@ -97,6 +97,7 @@ let
           nickcao
           _0x4A6F
           teutat3s
+          herbetom
         ];
         knownVulnerabilities = (lib.optional eol "Garage version ${version} is EOL");
         inherit broken;
