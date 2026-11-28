From: "IanHollow" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linearmouse: add meta.mainDarwinApp
Date: Sat, 28 Nov 2026 07:52:10 +0000
Message-ID: <594476.patch.fe64aa362fe7@nixpkgs.nixlore.dev>
In-Reply-To: <594476@nixpkgs.nixlore.dev>
References: <594476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594476/commits/fe64aa362fe7f26484bf8c47bcfda39afd1e6c39
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6.2-sol)
---
 pkgs/by-name/li/linearmouse/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/linearmouse/package.nix b/pkgs/by-name/li/linearmouse/package.nix
index 6def39908c86..6e01fba7acd5 100644
--- a/pkgs/by-name/li/linearmouse/package.nix
+++ b/pkgs/by-name/li/linearmouse/package.nix
@@ -41,6 +41,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     downloadPage = "https://github.com/linearmouse/linearmouse/releases";
     homepage = "https://github.com/linearmouse/linearmouse";
     license = lib.licenses.mit;
+    mainDarwinApp = "LinearMouse.app";
     platforms = lib.platforms.darwin;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     maintainers = with lib.maintainers; [ paige ];
