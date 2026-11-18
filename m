From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vouch-proxy: 0.48.0 -> 0.50.0
Date: Wed, 18 Nov 2026 23:55:55 +0000
Message-ID: <590165.patch.7c4725ca96cd@nixpkgs.nixlore.dev>
In-Reply-To: <590165@nixpkgs.nixlore.dev>
References: <590165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590165/commits/7c4725ca96cdc53ee20ea978533c0d319c00da83
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/vouch-proxy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vo/vouch-proxy/package.nix b/pkgs/by-name/vo/vouch-proxy/package.nix
index 636f5cdb9366..c19a7bb6e3a8 100644
--- a/pkgs/by-name/vo/vouch-proxy/package.nix
+++ b/pkgs/by-name/vo/vouch-proxy/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "vouch-proxy";
-  version = "0.48.0";
+  version = "0.50.0";
 
   src = fetchFromGitHub {
     owner = "vouch";
     repo = "vouch-proxy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QJoZqz3kQCUqEBu9hjTBrGMrNTiNi4LXKyi0EFSZNy8=";
+    hash = "sha256-orpiVQUJ66SiWISaO5FxrZlfYlD23ffTi0CHoGnRV78=";
   };
 
-  vendorHash = "sha256-Ma5/S2PXQ9lByIpIfkkLeiw/9rvmasSMElE1VoGIEHc=";
+  vendorHash = "sha256-aiwIByM619Ps/xNAVeOsII9XKzMguMF3Pi3phgPtneQ=";
 
   ldflags = [
     "-s"
