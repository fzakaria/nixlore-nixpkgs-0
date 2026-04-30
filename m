From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/53] bluetuith: update GitHub owner name
Date: Thu, 30 Apr 2026 00:12:22 +0000
Message-ID: <514908.patch.b0eda90855b0@nixpkgs.nixlore.dev>
In-Reply-To: <514908@nixpkgs.nixlore.dev>
References: <514908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514908/commits/b0eda90855b0a9e779f6a2766a2515b18cd92d91
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bluetuith/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bl/bluetuith/package.nix b/pkgs/by-name/bl/bluetuith/package.nix
index 3443eb54e384..1a6e1b1b46dc 100644
--- a/pkgs/by-name/bl/bluetuith/package.nix
+++ b/pkgs/by-name/bl/bluetuith/package.nix
@@ -10,7 +10,7 @@ buildGoModule (finalAttrs: {
   version = "0.2.6";
 
   src = fetchFromGitHub {
-    owner = "darkhz";
+    owner = "bluetuith-org";
     repo = "bluetuith";
     tag = "v${finalAttrs.version}";
     hash = "sha256-jxN4FLefv+edlpBnwDN/pBxZ7sHkv2w+R2tUeNCI6Tw=";
@@ -38,8 +38,8 @@ buildGoModule (finalAttrs: {
       manage Bluetooth-based networking/tethering (PANU/DUN) and remote control
       devices. The TUI has mouse support.
     '';
-    homepage = "https://github.com/darkhz/bluetuith";
-    changelog = "https://github.com/darkhz/bluetuith/releases/tag/v${finalAttrs.version}";
+    homepage = "https://github.com/bluetuith-org/bluetuith";
+    changelog = "https://github.com/bluetuith-org/bluetuith/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
     mainProgram = "bluetuith";
