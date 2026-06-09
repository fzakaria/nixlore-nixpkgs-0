From: "eyjhb" <eyjhbb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] alvr: add eyjhb as maintainer
Date: Tue, 09 Jun 2026 09:23:52 +0000
Message-ID: <529846.patch.a15ef2b03464@nixpkgs.nixlore.dev>
In-Reply-To: <529846@nixpkgs.nixlore.dev>
References: <529846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529846/commits/a15ef2b03464bb7155848d9bf79b7d613ca2b0fe
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 591867b0105ad5bd4170e8c6cbb69b68f61a1ebd)
---
 pkgs/by-name/al/alvr/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/al/alvr/package.nix b/pkgs/by-name/al/alvr/package.nix
index e236e8fc2d62..d3ba6a6d1a68 100644
--- a/pkgs/by-name/al/alvr/package.nix
+++ b/pkgs/by-name/al/alvr/package.nix
@@ -165,6 +165,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       luNeder
       jopejoe1
+      eyjhb
     ];
     platforms = lib.platforms.linux;
   };
