From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-components.yandex-station: add meta.changelog
Date: Sun, 14 Sep 2025 22:21:30 +0000
Message-ID: <443013.patch.53d340f66e75@nixpkgs.nixlore.dev>
In-Reply-To: <443013@nixpkgs.nixlore.dev>
References: <443013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443013/commits/53d340f66e7559bcdd73af09f24dcc5f97091195
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/yandex-station/package.nix  | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/custom-components/yandex-station/package.nix b/pkgs/servers/home-assistant/custom-components/yandex-station/package.nix
index 85ffc9ac6d46..61bb77eeab23 100644
--- a/pkgs/servers/home-assistant/custom-components/yandex-station/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/yandex-station/package.nix
@@ -39,6 +39,7 @@ buildHomeAssistantComponent rec {
   ++ (home-assistant.getPackages "stream" home-assistant.python.pkgs);
 
   meta = {
+    changelog = "https://github.com/AlexxIT/YandexStation/releases/tag/${src.tag}";
     description = "Controlling Yandex.Station and other smart home devices with Alice from Home Assistant";
     homepage = "https://github.com/AlexxIT/YandexStation";
     license = lib.licenses.mit;
