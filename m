From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] noriskclient-launcher-unwrapped: add meta.changelog
Date: Sat, 24 Jan 2026 10:17:51 +0000
Message-ID: <483317.patch.565234b5ed69@nixpkgs.nixlore.dev>
In-Reply-To: <483317@nixpkgs.nixlore.dev>
References: <483317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483317/commits/565234b5ed69435d44b44eb48cb6bb9614eb3cd9
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/noriskclient-launcher-unwrapped/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/no/noriskclient-launcher-unwrapped/package.nix b/pkgs/by-name/no/noriskclient-launcher-unwrapped/package.nix
index 8969d8c9c475..223a217d8b02 100644
--- a/pkgs/by-name/no/noriskclient-launcher-unwrapped/package.nix
+++ b/pkgs/by-name/no/noriskclient-launcher-unwrapped/package.nix
@@ -78,6 +78,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   meta = {
+    changelog = "https://github.com/NoRiskClient/noriskclient-launcher/blob/v3/changelogs/${finalAttrs.version}.txt";
     description = "Minecraft Launcher for NoRisk Client";
     homepage = "https://norisk.gg";
     license = lib.licenses.gpl3Only;
