From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] mautrix-signal: add logn to maintainers
Date: Tue, 17 Nov 2026 05:45:43 +0000
Message-ID: <589341.patch.d950e7708bab@nixpkgs.nixlore.dev>
In-Reply-To: <589341@nixpkgs.nixlore.dev>
References: <589341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589341/commits/d950e7708bab8e3b5f96c63cc8a50324449268ad
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
