From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/28] wine: specify meta.identifiers.cpeParts
Date: Wed, 30 Sep 2026 15:15:25 +0000
Message-ID: <568700.patch.62fd126f3e29@nixpkgs.nixlore.dev>
In-Reply-To: <568700@nixpkgs.nixlore.dev>
References: <568700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568700/commits/62fd126f3e290ecfbd9367279404a809370b2a19
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/wine/base.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/emulators/wine/base.nix b/pkgs/applications/emulators/wine/base.nix
index 776dceef6050..80c20fa6f1cf 100644
--- a/pkgs/applications/emulators/wine/base.nix
+++ b/pkgs/applications/emulators/wine/base.nix
@@ -383,6 +383,7 @@ stdenv.mkDerivation (
         reckenrode
       ];
       inherit mainProgram;
+      identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "winehq" version;
     };
   }
 )
