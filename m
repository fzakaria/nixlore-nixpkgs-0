From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] nlohmann_json: add miniharinn as maintainer
Date: Sun, 07 Jun 2026 13:24:57 +0000
Message-ID: <529131.patch.6e7c01e1522e@nixpkgs.nixlore.dev>
In-Reply-To: <529131@nixpkgs.nixlore.dev>
References: <529131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529131/commits/6e7c01e1522e95dbea01487c420f6429e71fd98d
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nl/nlohmann_json/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/nl/nlohmann_json/package.nix b/pkgs/by-name/nl/nlohmann_json/package.nix
index 6216661edcb7..bdff12968f83 100644
--- a/pkgs/by-name/nl/nlohmann_json/package.nix
+++ b/pkgs/by-name/nl/nlohmann_json/package.nix
@@ -67,5 +67,6 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/nlohmann/json/blob/develop/ChangeLog.md";
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ miniharinn ];
   };
 })
