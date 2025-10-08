From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lfe: 2.1.4 -> 2.2.0
Date: Wed, 08 Oct 2025 13:35:32 +0000
Message-ID: <449931.patch.736d50b22ada@nixpkgs.nixlore.dev>
In-Reply-To: <449931@nixpkgs.nixlore.dev>
References: <449931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449931/commits/736d50b22adaa8736164ec7ba982656f809de05e
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/lfe/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/lfe/default.nix b/pkgs/development/interpreters/lfe/default.nix
index 0baba8f8e374..ba29c073353f 100644
--- a/pkgs/development/interpreters/lfe/default.nix
+++ b/pkgs/development/interpreters/lfe/default.nix
@@ -19,8 +19,8 @@ let
     versions
     ;
 
-  version = "2.1.4";
-  hash = "sha256-mDavRI2it0SrSR0iBItm2MfjI+F/zCy38YSd2KpE0Hs=";
+  version = "2.2.0";
+  hash = "sha256-47lEUVU9Api1Yj1q+Ch8aIV8kaALhst1ty8RHTwMVcI=";
 
   maximumOTPVersion = "27";
   mainVersion = versions.major (getVersion erlang);
