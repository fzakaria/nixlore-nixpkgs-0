From: "IanHollow" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] notion-app: add meta.mainDarwinApp
Date: Sat, 28 Nov 2026 07:52:12 +0000
Message-ID: <594477.patch.059b59bac187@nixpkgs.nixlore.dev>
In-Reply-To: <594477@nixpkgs.nixlore.dev>
References: <594477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594477/commits/059b59bac187110fab6ad5736a9a8ed806791931
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6.2-sol)
---
 pkgs/by-name/no/notion-app/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/no/notion-app/package.nix b/pkgs/by-name/no/notion-app/package.nix
index 767bda0e3b33..534951d6dff9 100644
--- a/pkgs/by-name/no/notion-app/package.nix
+++ b/pkgs/by-name/no/notion-app/package.nix
@@ -30,6 +30,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     description = "App to write, plan, collaborate, and get organised";
     homepage = "https://www.notion.so/";
     license = lib.licenses.unfree;
+    mainDarwinApp = "Notion.app";
     maintainers = with lib.maintainers; [
       xiaoxiangmoe
       pradyuman
