From: "Naxdy" <naxdy@naxdy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] linphonePackages.linphone-sdk: 5.4.48 -> 5.4.85
Date: Mon, 09 Mar 2026 10:34:30 +0000
Message-ID: <498183.patch.8c6792a5ba59@nixpkgs.nixlore.dev>
In-Reply-To: <498183@nixpkgs.nixlore.dev>
References: <498183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498183/commits/8c6792a5ba59c9410550a0d3ebe38180fb8b999e
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9b6c4f47d0f7e24e6b69be6d3bc5abf4095c9a49)
---
 .../networking/instant-messengers/linphone/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/linphone/default.nix b/pkgs/applications/networking/instant-messengers/linphone/default.nix
index 6b6eb8ff58f3..814437cdac2a 100644
--- a/pkgs/applications/networking/instant-messengers/linphone/default.nix
+++ b/pkgs/applications/networking/instant-messengers/linphone/default.nix
@@ -8,8 +8,8 @@ makeScopeWithSplicing' {
   extra = self: {
     mkLinphoneDerivation = self.mk-linphone-derivation;
 
-    linphoneSdkVersion = "5.4.48";
-    linphoneSdkHash = "sha256-sOkq73YWbhpKJOk1dVc4tkg2+RuGyRK8/t4ckMIVVG8=";
+    linphoneSdkVersion = "5.4.85";
+    linphoneSdkHash = "sha256-mdJDCuCaZlcQ92P6oMgH/8iWgm8hGz8gTVUilC+yaSU=";
   };
   f =
     self:
