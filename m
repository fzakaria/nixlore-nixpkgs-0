From: "DocBrown101" <docbrown@tutanota.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sourcegit: added missing link category entry 'Development'
Date: Sun, 16 Nov 2025 09:50:30 +0000
Message-ID: <462178.patch.bb9d705d23d5@nixpkgs.nixlore.dev>
In-Reply-To: <462178@nixpkgs.nixlore.dev>
References: <462178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462178/commits/bb9d705d23d5c0b1dc93c90efea92bf9b3a94da1
X-GitHub-Login: DocBrown101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sourcegit/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/so/sourcegit/package.nix b/pkgs/by-name/so/sourcegit/package.nix
index b357dbd4dedf..1686095e904f 100644
--- a/pkgs/by-name/so/sourcegit/package.nix
+++ b/pkgs/by-name/so/sourcegit/package.nix
@@ -80,6 +80,7 @@ buildDotnetModule (finalAttrs: {
       exec = "SourceGit";
       icon = "SourceGit";
       desktopName = "SourceGit";
+      categories = [ "Development" ];
       terminal = false;
       comment = finalAttrs.meta.description;
     })
