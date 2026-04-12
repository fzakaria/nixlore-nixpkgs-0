From: "rafaelrc7" <contact@rafaelrc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] golazo: Set __structuredAttrs to true
Date: Sun, 12 Apr 2026 17:28:17 +0000
Message-ID: <509319.patch.2a3f259adad2@nixpkgs.nixlore.dev>
In-Reply-To: <509319@nixpkgs.nixlore.dev>
References: <509319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509319/commits/2a3f259adad2c004c54d8ca45da4a21a18f3d788
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2bb029a32db8cf23d0b3ea79e1f90ec2e44597aa)

Fixes linter complaints for new packages.
---
 pkgs/by-name/go/golazo/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/go/golazo/package.nix b/pkgs/by-name/go/golazo/package.nix
index ab4a5b8f442a..7dab451dc34f 100644
--- a/pkgs/by-name/go/golazo/package.nix
+++ b/pkgs/by-name/go/golazo/package.nix
@@ -27,6 +27,8 @@ buildGoModule (finalAttrs: {
     "-X github.com/0xjuanma/golazo/cmd.Version=v${finalAttrs.version}"
   ];
 
+  __structuredAttrs = true;
+
   passthru.updateScript = gitUpdater {
     rev-prefix = "v";
   };
