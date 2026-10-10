From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] openjk: fix update script
Date: Sat, 10 Oct 2026 14:23:01 +0000
Message-ID: <572507.patch.fc2b7121fa35@nixpkgs.nixlore.dev>
In-Reply-To: <572507@nixpkgs.nixlore.dev>
References: <572507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572507/commits/fc2b7121fa3591497c13cce6c75a9d23bfaad5e4
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openjk/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openjk/package.nix b/pkgs/by-name/op/openjk/package.nix
index aa4d8c125669..52b97d44885e 100644
--- a/pkgs/by-name/op/openjk/package.nix
+++ b/pkgs/by-name/op/openjk/package.nix
@@ -152,7 +152,7 @@ stdenv.mkDerivation {
     done
   '';
 
-  passthru.updateScript = unstableGitUpdater { };
+  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
 
   meta = {
     description = "Open-source engine for Star Wars Jedi Academy game";
