From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quakespasm: set license
Date: Tue, 05 May 2026 19:13:38 +0000
Message-ID: <516988.patch.97f3a05a872b@nixpkgs.nixlore.dev>
In-Reply-To: <516988@nixpkgs.nixlore.dev>
References: <516988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516988/commits/97f3a05a872b93da220d5ac96e39f122a5eb1b10
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

source: https://sourceforge.net/p/quakespasm/quakespasm/ci/master/tree/Quakespasm.txt#l1321
---
 pkgs/by-name/qu/quakespasm/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/qu/quakespasm/package.nix b/pkgs/by-name/qu/quakespasm/package.nix
index d76476cce0e1..81251881f2ed 100644
--- a/pkgs/by-name/qu/quakespasm/package.nix
+++ b/pkgs/by-name/qu/quakespasm/package.nix
@@ -128,5 +128,9 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ mikroskeem ];
     mainProgram = "quake";
+    license = lib.licenses.AND [
+      lib.licenses.gpl2Only
+      lib.licenses.cc-by-30
+    ];
   };
 })
