From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] teleport: Add andersk as co-maintainer
Date: Sat, 14 Nov 2026 21:11:32 +0000
Message-ID: <588350.patch.05ec415d9451@nixpkgs.nixlore.dev>
In-Reply-To: <588350@nixpkgs.nixlore.dev>
References: <588350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588350/commits/05ec415d945134f54e817502e456d89cf8b541b6
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
---
 pkgs/build-support/teleport/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/teleport/default.nix b/pkgs/build-support/teleport/default.nix
index 317f3b6615cf..8ef8e9780d78 100644
--- a/pkgs/build-support/teleport/default.nix
+++ b/pkgs/build-support/teleport/default.nix
@@ -213,6 +213,7 @@ buildGoModule (finalAttrs: {
     homepage = "https://goteleport.com/";
     license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [
+      andersk
       arianvp
       justinas
       sigma
