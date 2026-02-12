From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cfn-nag: remove version from bundlerEnv
Date: Thu, 12 Feb 2026 09:27:40 +0000
Message-ID: <489734.patch.756ba3eafcad@nixpkgs.nixlore.dev>
In-Reply-To: <489734@nixpkgs.nixlore.dev>
References: <489734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489734/commits/756ba3eafcad2ba40cc49c6941ab1cbfbcc0f076
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cf/cfn-nag/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/cf/cfn-nag/package.nix b/pkgs/by-name/cf/cfn-nag/package.nix
index 71c198c9a9b7..b5f7cd01298a 100644
--- a/pkgs/by-name/cf/cfn-nag/package.nix
+++ b/pkgs/by-name/cf/cfn-nag/package.nix
@@ -7,7 +7,6 @@
 
 bundlerEnv {
   pname = "cfn-nag";
-  version = "0.8.10";
 
   inherit ruby;
   gemdir = ./.;
