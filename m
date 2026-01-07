From: "Misaka13514" <Misaka13514@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] charles: add Misaka13514 to maintainers
Date: Wed, 07 Jan 2026 04:50:31 +0000
Message-ID: <477629.patch.fdd777191e9f@nixpkgs.nixlore.dev>
In-Reply-To: <477629@nixpkgs.nixlore.dev>
References: <477629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477629/commits/fdd777191e9f5d6eaa78f92c447148be23de8f82
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/charles/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/charles/default.nix b/pkgs/applications/networking/charles/default.nix
index f30c4262a176..380e381171b4 100644
--- a/pkgs/applications/networking/charles/default.nix
+++ b/pkgs/applications/networking/charles/default.nix
@@ -83,6 +83,7 @@ let
         maintainers = with lib.maintainers; [
           kalbasit
           kashw2
+          Misaka13514
         ];
         sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
         license = lib.licenses.unfree;
