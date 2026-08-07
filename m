From: "MarkRijckenberg" <markrijckenberg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] Fix package.nix formatting and add newline at end
Date: Fri, 07 Aug 2026 17:05:54 +0000
Message-ID: <550241.patch.0012e7f79ae6@nixpkgs.nixlore.dev>
In-Reply-To: <550241@nixpkgs.nixlore.dev>
References: <550241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550241/commits/0012e7f79ae61b0d95c80f54a967c7562e6c9c00
X-GitHub-Login: MarkRijckenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hw/hwall/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/hw/hwall/package.nix b/pkgs/by-name/hw/hwall/package.nix
index 8d512125883b..be6e3b73391f 100644
--- a/pkgs/by-name/hw/hwall/package.nix
+++ b/pkgs/by-name/hw/hwall/package.nix
@@ -74,3 +74,4 @@ rustPlatform.buildRustPackage (finalAttrs: {
     platforms = platforms.linux;
   };
 }
+)
