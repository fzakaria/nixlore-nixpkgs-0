From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/28] podman: specify meta.identifiers.cpeParts
Date: Wed, 30 Sep 2026 15:15:41 +0000
Message-ID: <568700.patch.c37fe6522ec0@nixpkgs.nixlore.dev>
In-Reply-To: <568700@nixpkgs.nixlore.dev>
References: <568700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568700/commits/c37fe6522ec0faed84a66205e8ed35998899b8d7
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/podman/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/po/podman/package.nix b/pkgs/by-name/po/podman/package.nix
index e52c88427a2c..c1381130234f 100644
--- a/pkgs/by-name/po/podman/package.nix
+++ b/pkgs/by-name/po/podman/package.nix
@@ -205,5 +205,6 @@ buildGoModule (finalAttrs: {
     teams = [ lib.teams.podman ];
     mainProgram = "podman";
     platforms = lib.platforms.unix;
+    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "podman_project" finalAttrs.version;
   };
 })
