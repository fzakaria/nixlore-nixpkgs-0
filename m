From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] openxcom: update meta
Date: Fri, 16 Oct 2026 23:52:15 +0000
Message-ID: <575042.patch.e5b82f367033@nixpkgs.nixlore.dev>
In-Reply-To: <575042@nixpkgs.nixlore.dev>
References: <575042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575042/commits/e5b82f3670331e00d908a707d5f4357e95b280eb
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openxcom/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openxcom/package.nix b/pkgs/by-name/op/openxcom/package.nix
index caf33517a9a3..a1086c770320 100644
--- a/pkgs/by-name/op/openxcom/package.nix
+++ b/pkgs/by-name/op/openxcom/package.nix
@@ -50,8 +50,17 @@ stdenv.mkDerivation (finalAttrs: {
   passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
 
   meta = {
-    description = "Open source clone of UFO: Enemy Unknown";
+    description = "Open source clone of UFO: Enemy Unknown and X-COM: Terror From the Deep (legacy version)";
+    longDescription = ''
+      OpenXcom is an open source clone of UFO: Enemy Unknown (X-COM: UFO
+      Defense) and X-COM: Terror From the Deep. It requires the data files
+      from either or both of the original games.
+
+      OpenXcom is kept as a legacy version which only receives bugfixes. Its
+      developers recommend OpenXcom Extended instead, see openxcom-extended.
+    '';
     homepage = "https://openxcom.org";
+    downloadPage = "https://openxcom.org/download/";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ keenanweaver ];
     mainProgram = "openxcom";
