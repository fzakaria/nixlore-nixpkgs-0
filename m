From: "Igor Melo" <igoracmelo@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] libretro.melondsds: add note about updateScript to avoid breaking it
Date: Wed, 10 Jun 2026 03:56:03 +0000
Message-ID: <530210.patch.d3ae94f3b95f@nixpkgs.nixlore.dev>
In-Reply-To: <530210@nixpkgs.nixlore.dev>
References: <530210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530210/commits/d3ae94f3b95f166e1a776bfef11a6f464e0a3fb5
X-GitHub-Login: igorcafe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/melondsds.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/emulators/libretro/cores/melondsds.nix b/pkgs/applications/emulators/libretro/cores/melondsds.nix
index cfcddf3a523a..67a04500c12d 100644
--- a/pkgs/applications/emulators/libretro/cores/melondsds.nix
+++ b/pkgs/applications/emulators/libretro/cores/melondsds.nix
@@ -21,6 +21,7 @@
   writeShellApplication,
 }:
 let
+  # NOTE: before changing the following fetches, see the updateScript below
   # https://github.com/JesseTG/melonds-ds/blob/33c48260402865ef77667487528efd5ca7ce1233/cmake/FetchDependencies.cmake#L44
   melonDS-src = fetchFromGitHub {
     owner = "JesseTG";
