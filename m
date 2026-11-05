From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] knossosnet: add sourceProvenance
Date: Thu, 05 Nov 2026 04:00:08 +0000
Message-ID: <583452.patch.b3c21f3729b7@nixpkgs.nixlore.dev>
In-Reply-To: <583452@nixpkgs.nixlore.dev>
References: <583452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583452/commits/b3c21f3729b7693c03100227a88a91d66943fbde
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kn/knossosnet/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/kn/knossosnet/package.nix b/pkgs/by-name/kn/knossosnet/package.nix
index 275e94ca608a..6d75d0a91e9b 100644
--- a/pkgs/by-name/kn/knossosnet/package.nix
+++ b/pkgs/by-name/kn/knossosnet/package.nix
@@ -72,6 +72,10 @@ buildDotnetModule (finalAttrs: {
     description = "Multi-platform launcher for Freespace 2 Open";
     homepage = "https://fsnebula.org/knossos/";
     license = lib.licenses.gpl3Only;
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryNativeCode
+    ];
     mainProgram = "Knossos.NET";
     maintainers = with lib.maintainers; [ cdombroski ];
     platforms = lib.platforms.unix;
