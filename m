From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/58] ps2patchelf: correct license to GPL-3.0-only
Date: Sat, 26 Sep 2026 23:29:37 +0000
Message-ID: <567277.patch.db2a749d2ba0@nixpkgs.nixlore.dev>
In-Reply-To: <567277@nixpkgs.nixlore.dev>
References: <567277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567277/commits/db2a749d2ba0edf7f6d6c00c7b63cc17a16152e9
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/ps2patchelf/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ps/ps2patchelf/package.nix b/pkgs/by-name/ps/ps2patchelf/package.nix
index 409592dc5353..e59fb9924ae9 100644
--- a/pkgs/by-name/ps/ps2patchelf/package.nix
+++ b/pkgs/by-name/ps/ps2patchelf/package.nix
@@ -35,6 +35,6 @@ buildDotnetModule rec {
     description = "Very basic tool for converting PCSX2 .pnach cheats to game executable patches";
     maintainers = [ lib.maintainers.gigahawk ];
     mainProgram = "PS2PatchElf";
-    license = lib.licenses.mit;
+    license = lib.licenses.gpl3Only;
   };
 }
