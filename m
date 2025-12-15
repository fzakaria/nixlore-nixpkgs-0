From: "Taeer Bar-Yam" <taeer@bar-yam.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linphone: fix sdk hash
Date: Mon, 15 Dec 2025 18:00:14 +0000
Message-ID: <471087.patch.fa308c6b96e9@nixpkgs.nixlore.dev>
In-Reply-To: <471087@nixpkgs.nixlore.dev>
References: <471087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471087/commits/fa308c6b96e945d2f456f53b911e4daf5211acc3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4ef5c0c32dfb762d09ae1982eed3129359503f5c)
---
 .../networking/instant-messengers/linphone/default.nix          | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/linphone/default.nix b/pkgs/applications/networking/instant-messengers/linphone/default.nix
index 41273eb64b05..bd20ef145db2 100644
--- a/pkgs/applications/networking/instant-messengers/linphone/default.nix
+++ b/pkgs/applications/networking/instant-messengers/linphone/default.nix
@@ -9,7 +9,7 @@ makeScopeWithSplicing' {
     mkLinphoneDerivation = self.mk-linphone-derivation;
 
     linphoneSdkVersion = "5.4.67";
-    linphoneSdkHash = "sha256-QM4EVm7VJeOTt5Dc4DFAJOrGphCRcGniN0Tnfl4zab8=";
+    linphoneSdkHash = "sha256-YG+GF6En1r8AYoIj7E5hqPcmXidMmO0ZKVx/YC5w55I=";
   };
   f =
     self:
