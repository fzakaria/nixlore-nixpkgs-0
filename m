From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sftool-gui: 1.1.4-unstable-2026-04-16 -> 1.2.1
Date: Thu, 07 May 2026 15:37:14 +0000
Message-ID: <517732.patch.edc5aae4e5cc@nixpkgs.nixlore.dev>
In-Reply-To: <517732@nixpkgs.nixlore.dev>
References: <517732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517732/commits/edc5aae4e5cc40de7be970ed1f6d3bdc0eedfb3f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sf/sftool-gui/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sf/sftool-gui/package.nix b/pkgs/by-name/sf/sftool-gui/package.nix
index 1f5e876ad3ba..7e56791ae1f8 100644
--- a/pkgs/by-name/sf/sftool-gui/package.nix
+++ b/pkgs/by-name/sf/sftool-gui/package.nix
@@ -23,7 +23,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sftool-gui";
-  version = "1.1.4-unstable-2026-04-16";
+  version = "1.2.1";
   src = fetchFromGitHub {
     owner = "OpenSiFli";
     repo = "sftool-gui";
