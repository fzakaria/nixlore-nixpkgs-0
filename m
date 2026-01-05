From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] prosody: add meta.changelog
Date: Mon, 05 Jan 2026 18:23:57 +0000
Message-ID: <477233.patch.3292f7be3c28@nixpkgs.nixlore.dev>
In-Reply-To: <477233@nixpkgs.nixlore.dev>
References: <477233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477233/commits/3292f7be3c289bb3fc72a8365c45628b9b200573
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/xmpp/prosody/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/xmpp/prosody/default.nix b/pkgs/servers/xmpp/prosody/default.nix
index 776e5eeecc50..3641e8884f4d 100644
--- a/pkgs/servers/xmpp/prosody/default.nix
+++ b/pkgs/servers/xmpp/prosody/default.nix
@@ -114,6 +114,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Open-source XMPP application server written in Lua";
     license = lib.licenses.mit;
+    changelog = "https://prosody.im/doc/release/${finalAttrs.version}";
     homepage = "https://prosody.im";
     platforms = lib.platforms.linux;
     mainProgram = "prosody";
