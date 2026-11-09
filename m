From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] garage: add anish to maintainers
Date: Mon, 09 Nov 2026 10:00:31 +0000
Message-ID: <585360.patch.37b67436a263@nixpkgs.nixlore.dev>
In-Reply-To: <585360@nixpkgs.nixlore.dev>
References: <585360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585360/commits/37b67436a263583dce38fb2ea2d9782ced42f8f4
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/tools/filesystems/garage/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/filesystems/garage/default.nix b/pkgs/tools/filesystems/garage/default.nix
index bd56ce2bf676..00a4ca600fe7 100644
--- a/pkgs/tools/filesystems/garage/default.nix
+++ b/pkgs/tools/filesystems/garage/default.nix
@@ -109,6 +109,7 @@ let
           _0x4A6F
           teutat3s
           herbetom
+          anish
         ];
         knownVulnerabilities = (lib.optional eol "Garage version ${version} is EOL");
         inherit broken;
