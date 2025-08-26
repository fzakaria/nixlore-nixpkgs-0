From: "SchweGELBin" <abramjannikmichael06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mautrix-signal: add SchweGELBin as maintainer
Date: Tue, 26 Aug 2025 16:56:21 +0000
Message-ID: <437184.patch.264c95881145@nixpkgs.nixlore.dev>
In-Reply-To: <437184@nixpkgs.nixlore.dev>
References: <437184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437184/commits/264c9588114593e06e1ff66c1b36a8838b1c0ac2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e3f96eb478d7c2de9d7aedcf59e39b4796e9f9e4)
---
 pkgs/by-name/ma/mautrix-signal/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ma/mautrix-signal/package.nix b/pkgs/by-name/ma/mautrix-signal/package.nix
index 37c4610806ac..f9a10e41c272 100644
--- a/pkgs/by-name/ma/mautrix-signal/package.nix
+++ b/pkgs/by-name/ma/mautrix-signal/package.nix
@@ -68,6 +68,7 @@ buildGoModule rec {
     maintainers = with maintainers; [
       pentane
       ma27
+      SchweGELBin
     ];
     mainProgram = "mautrix-signal";
   };
