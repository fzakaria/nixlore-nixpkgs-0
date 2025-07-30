From: "nukdokplex" <nukdokplex@nukdokplex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ayugram-desktop: fix mainProgram
Date: Wed, 30 Jul 2025 23:11:29 +0000
Message-ID: <429700.patch.be9b3e4fec0b@nixpkgs.nixlore.dev>
In-Reply-To: <429700@nixpkgs.nixlore.dev>
References: <429700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429700/commits/be9b3e4fec0bab16bb5816e9514787cb07ab6f57
X-GitHub-Login: nukdokplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ay/ayugram-desktop/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ay/ayugram-desktop/package.nix b/pkgs/by-name/ay/ayugram-desktop/package.nix
index e4e58d3a8010..4a7029bab9d6 100644
--- a/pkgs/by-name/ay/ayugram-desktop/package.nix
+++ b/pkgs/by-name/ay/ayugram-desktop/package.nix
@@ -26,7 +26,7 @@ telegram-desktop.override {
       passthru.updateScript = nix-update-script { };
 
       meta = previousAttrs.meta // {
-        mainProgram = if stdenv.hostPlatform.isLinux then "ayugram-desktop" else "AyuGram";
+        mainProgram = "AyuGram";
         description = "Desktop Telegram client with good customization and Ghost mode";
         longDescription = ''
           The best that could be in the world of Telegram clients.
