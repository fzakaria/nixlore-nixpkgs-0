From: "Joanes Grandjean" <jo@swissisland.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] octobot: licenses gpl3 -> gpl3Only; added sourceProvenance and maintainers
Date: Thu, 02 Apr 2026 10:03:18 +0000
Message-ID: <505971.patch.2e15b156b1f4@nixpkgs.nixlore.dev>
In-Reply-To: <505971@nixpkgs.nixlore.dev>
References: <505971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505971/commits/2e15b156b1f464d87d9c013d11f81a7e291c4dae
X-GitHub-Login: grandjeanlab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/octobot/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/oc/octobot/package.nix b/pkgs/by-name/oc/octobot/package.nix
index 815a50ff4fc4..c5dc99976702 100644
--- a/pkgs/by-name/oc/octobot/package.nix
+++ b/pkgs/by-name/oc/octobot/package.nix
@@ -53,7 +53,9 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/Drakkar-Software/OctoBot/blob/v${finalAttrs.version}/CHANGELOG.md";
     description = "Octobot is a powerful open-source cryptocurrency trading robot.";
     homepage = "https://www.octobot.cloud";
-    license = lib.licenses.gpl3;
+    license = lib.licenses.gpl3Only;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ grandjeanlab ];
     mainProgram = "OctoBot";
     platforms = [
       "x86_64-linux"
