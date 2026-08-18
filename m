From: "Ravi Arnan Irianto" <raviarnankeren@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pkgtop: add ravi-arnan as maintainer
Date: Tue, 18 Aug 2026 20:05:32 +0000
Message-ID: <554044.patch.3b2c3a10ff4c@nixpkgs.nixlore.dev>
In-Reply-To: <554044@nixpkgs.nixlore.dev>
References: <554044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554044/commits/3b2c3a10ff4c895b6d1503b9721bb4314af7e2ae
X-GitHub-Login: ravi-arnan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package has had no maintainer since #455942. Adopting it as part of
the tracking issue #458096.

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/by-name/pk/pkgtop/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pk/pkgtop/package.nix b/pkgs/by-name/pk/pkgtop/package.nix
index 05d1e1c78fa6..11081d093aea 100644
--- a/pkgs/by-name/pk/pkgtop/package.nix
+++ b/pkgs/by-name/pk/pkgtop/package.nix
@@ -26,7 +26,7 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/orhun/pkgtop";
     changelog = "https://github.com/orhun/pkgtop/releases/tag/${finalAttrs.version}";
     license = lib.licenses.gpl3Only;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ ravi-arnan ];
     mainProgram = "pkgtop";
   };
 })
