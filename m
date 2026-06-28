From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] podman: Limit the platform to linux
Date: Sun, 28 Jun 2026 17:01:23 +0000
Message-ID: <536367.patch.5973dc7bc50a@nixpkgs.nixlore.dev>
In-Reply-To: <536367@nixpkgs.nixlore.dev>
References: <536367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536367/commits/5973dc7bc50a23d20afd187d5914eddff577b075
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ebd782baf852fa9223ad5aabd04e9071edd7c9fd)
---
 pkgs/by-name/po/podman/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/po/podman/package.nix b/pkgs/by-name/po/podman/package.nix
index 0f2c6f07607a..f8314ebeefcf 100644
--- a/pkgs/by-name/po/podman/package.nix
+++ b/pkgs/by-name/po/podman/package.nix
@@ -204,5 +204,6 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.asl20;
     teams = [ lib.teams.podman ];
     mainProgram = "podman";
+    platforms = lib.platforms.linux;
   };
 })
