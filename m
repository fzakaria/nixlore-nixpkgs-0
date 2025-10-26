From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] darwin-aliases: keep sorted
Date: Sun, 26 Oct 2025 11:42:48 +0000
Message-ID: <455798.patch.3b6b9ffc2d40@nixpkgs.nixlore.dev>
In-Reply-To: <455798@nixpkgs.nixlore.dev>
References: <455798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455798/commits/3b6b9ffc2d40ef5afecbbb129fe014b2dab713a5
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/darwin-aliases.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/darwin-aliases.nix b/pkgs/top-level/darwin-aliases.nix
index 40111893ae9a..94fdb5cbd33d 100644
--- a/pkgs/top-level/darwin-aliases.nix
+++ b/pkgs/top-level/darwin-aliases.nix
@@ -99,6 +99,7 @@ stubs
   # even there are seemingly no usages of it
   cctools = pkgs.cctools; # Added 2024-07-17
 
+  # keep-sorted start case=no numeric=yes
   bsdmake = lib.warnOnInstantiate "`darwin.bsdmake` has been replaced by `pkgs.bmake`" pkgs.bmake; # Added 2025-11-30
   cctools-apple = lib.warnOnInstantiate "`darwin.cctools-apple` has been replaced by `pkgs.cctools`" pkgs.cctools; # Added 2024-07-01
   cctools-llvm = lib.warnOnInstantiate "`darwin.cctools-llvm` has been replaced by `pkgs.cctools`" pkgs.cctools; # Added 2024-07-01
@@ -114,4 +115,5 @@ stubs
   openwith = lib.warnOnInstantiate "`darwin.openwith` has been replaced by `pkgs.openwith`" pkgs.openwith; # Added 2025-11-28
   stdenvNoCF = throw "`darwin.stdenvNoCF` has been removed; use `stdenv` or `stdenvNoCC`"; # Converted to throw 2025-07-29
   sudo = throw "`darwin.sudo` has been removed, because it was impure and unused"; # Added 2025-10-18
+  # keep-sorted end
 }
