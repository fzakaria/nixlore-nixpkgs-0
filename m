From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] compass: remove version from bundlerEnv
Date: Thu, 12 Feb 2026 09:27:41 +0000
Message-ID: <489734.patch.22f0092301e8@nixpkgs.nixlore.dev>
In-Reply-To: <489734@nixpkgs.nixlore.dev>
References: <489734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489734/commits/22f0092301e865754cbc3251246b80dbf3f460e0
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/compass/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/tools/compass/default.nix b/pkgs/development/tools/compass/default.nix
index cbf28b43f425..e09f5e9f3926 100644
--- a/pkgs/development/tools/compass/default.nix
+++ b/pkgs/development/tools/compass/default.nix
@@ -7,7 +7,6 @@
 
 bundlerEnv {
   pname = "compass";
-  version = "1.0.3";
 
   inherit ruby;
   gemdir = ./.;
