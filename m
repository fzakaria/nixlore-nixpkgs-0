From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] mautrix-signal: add logn to maintainers
Date: Fri, 20 Nov 2026 15:18:01 +0000
Message-ID: <590888.patch.91ef84b33027@nixpkgs.nixlore.dev>
In-Reply-To: <590888@nixpkgs.nixlore.dev>
References: <590888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590888/commits/91ef84b33027e1eecbf6882e9b9487b0d6f48106
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d950e7708bab8e3b5f96c63cc8a50324449268ad)
---
 pkgs/by-name/ma/mautrix-signal/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ma/mautrix-signal/package.nix b/pkgs/by-name/ma/mautrix-signal/package.nix
index 177f289669e5..c7620fa88159 100644
--- a/pkgs/by-name/ma/mautrix-signal/package.nix
+++ b/pkgs/by-name/ma/mautrix-signal/package.nix
@@ -78,6 +78,7 @@ buildGoModule (finalAttrs: {
       pentane
       ma27
       SchweGELBin
+      logn
     ];
     mainProgram = "mautrix-signal";
   };
