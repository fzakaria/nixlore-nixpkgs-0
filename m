From: "yvnth" <yvnth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] scenefx: add swarsel and yvnth as maintainers
Date: Thu, 09 Jul 2026 12:27:04 +0000
Message-ID: <539969.patch.8952da08a923@nixpkgs.nixlore.dev>
In-Reply-To: <539969@nixpkgs.nixlore.dev>
References: <539969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539969/commits/8952da08a923972e97a2c15a2c197ad6e184d382
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/scenefx/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/scenefx/default.nix b/pkgs/development/libraries/scenefx/default.nix
index 7a53a97b3baf..b6ecb7a9c080 100644
--- a/pkgs/development/libraries/scenefx/default.nix
+++ b/pkgs/development/libraries/scenefx/default.nix
@@ -76,7 +76,11 @@ let
         homepage = "https://github.com/wlrfx/scenefx";
         changelog = "https://github.com/wlrfx/scenefx/releases/tag/${finalAttrs.version}";
         license = lib.licenses.mit;
-        maintainers = [ ];
+        maintainers = with lib.maintainers; [
+          swarsel
+          yvnth
+        ];
+
         mainProgram = "scenefx";
         pkgConfigModules = [ "scenefx-${lib.versions.majorMinor finalAttrs.version}" ];
         platforms = lib.platforms.all;
