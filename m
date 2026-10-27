From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/43] orca-slicer: install AppStream metainfo
Date: Tue, 27 Oct 2026 09:19:53 +0000
Message-ID: <579597.patch.29a0c446ed2d@nixpkgs.nixlore.dev>
In-Reply-To: <579597@nixpkgs.nixlore.dev>
References: <579597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579597/commits/29a0c446ed2d6403a7d405557fdde1fa67b5eaa1
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/or/orca-slicer/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/or/orca-slicer/package.nix b/pkgs/by-name/or/orca-slicer/package.nix
index 44a3ceb94b70..d92165ab489b 100644
--- a/pkgs/by-name/or/orca-slicer/package.nix
+++ b/pkgs/by-name/or/orca-slicer/package.nix
@@ -242,6 +242,7 @@ clangStdenv.mkDerivation (finalAttrs: {
 
   postInstall = ''
     rm $out/LICENSE.txt
+    install -Dm644 ../scripts/flatpak/com.orcaslicer.OrcaSlicer.metainfo.xml -t $out/share/metainfo
   '';
 
   meta = {
