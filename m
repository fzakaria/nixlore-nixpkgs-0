From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tt-metal: add tenstorrent team
Date: Wed, 28 Oct 2026 16:03:34 +0000
Message-ID: <580107.patch.f6abf2da4ed2@nixpkgs.nixlore.dev>
In-Reply-To: <580107@nixpkgs.nixlore.dev>
References: <580107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580107/commits/f6abf2da4ed2143f6c4ecb2903ff9db438dc8bf0
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/tt-metal/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/tt/tt-metal/package.nix b/pkgs/by-name/tt/tt-metal/package.nix
index a1997d2f3a43..22685175d3f7 100644
--- a/pkgs/by-name/tt/tt-metal/package.nix
+++ b/pkgs/by-name/tt/tt-metal/package.nix
@@ -103,6 +103,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "TT-NN operator library, and TT-Metalium low level kernel programming model";
     homepage = "https://github.com/tenstorrent/tt-metal";
+    teams = [ lib.teams.tenstorrent ];
     maintainers = with lib.maintainers; [ RossComputerGuy ];
     license = lib.licenses.asl20;
     platforms = lib.platforms.linux;
