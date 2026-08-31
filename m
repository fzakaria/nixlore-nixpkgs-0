From: "SkyNixty" <upenieksraivis1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tty-clock: add skynixty as maintainer
Date: Mon, 31 Aug 2026 02:12:29 +0000
Message-ID: <558215.patch.ca710771f06f@nixpkgs.nixlore.dev>
In-Reply-To: <558215@nixpkgs.nixlore.dev>
References: <558215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558215/commits/ca710771f06f4a4858b109158ca6d39bb7cbe911
X-GitHub-Login: SkyNixty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Added myself to tty-clock's meta.maintainers alongside existing maintainer (@k0ral)
- Fixed formatting
---
 pkgs/by-name/tt/tty-clock/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tt/tty-clock/package.nix b/pkgs/by-name/tt/tty-clock/package.nix
index a92f1bc7b268..10c71e9bcca8 100644
--- a/pkgs/by-name/tt/tty-clock/package.nix
+++ b/pkgs/by-name/tt/tty-clock/package.nix
@@ -40,7 +40,10 @@ stdenv.mkDerivation {
     license = lib.licenses.bsd3;
     description = "Digital clock in ncurses";
     platforms = lib.platforms.all;
-    maintainers = [ lib.maintainers.koral ];
+    maintainers = [
+      lib.maintainers.koral
+      lib.maintainers.skynixty
+    ];
     mainProgram = "tty-clock";
   };
 }
