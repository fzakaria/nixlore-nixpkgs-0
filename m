From: "Oleksii Filonenko" <github@brightone.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gyroflow: add changelog and Darwin app metadata
Date: Tue, 01 Dec 2026 13:33:50 +0000
Message-ID: <596107.patch.6c2d831f2776@nixpkgs.nixlore.dev>
In-Reply-To: <596107@nixpkgs.nixlore.dev>
References: <596107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596107/commits/6c2d831f2776db822b42b29467c65677003503c4
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6.2-sol)
---
 pkgs/by-name/gy/gyroflow/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gy/gyroflow/package.nix b/pkgs/by-name/gy/gyroflow/package.nix
index 730e250ffc43..46b06b2a9dea 100644
--- a/pkgs/by-name/gy/gyroflow/package.nix
+++ b/pkgs/by-name/gy/gyroflow/package.nix
@@ -238,6 +238,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Advanced gyro-based video stabilization tool";
     homepage = "https://gyroflow.xyz";
+    changelog = "https://github.com/gyroflow/gyroflow/releases/tag/v${finalAttrs.version}";
+    mainDarwinApp = "Gyroflow.app";
     mainProgram = "gyroflow";
     license = with lib.licenses; [
       gpl3Plus
