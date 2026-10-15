From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pegasus-frontend: fix update script
Date: Thu, 15 Oct 2026 00:05:56 +0000
Message-ID: <574196.patch.b267a47911ac@nixpkgs.nixlore.dev>
In-Reply-To: <574196@nixpkgs.nixlore.dev>
References: <574196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574196/commits/b267a47911aca5821852889c960333ed969066e9
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/pegasus-frontend/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pe/pegasus-frontend/package.nix b/pkgs/by-name/pe/pegasus-frontend/package.nix
index 6ae1aab300fa..333d42ef2bee 100644
--- a/pkgs/by-name/pe/pegasus-frontend/package.nix
+++ b/pkgs/by-name/pe/pegasus-frontend/package.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation {
       SDL2
     ];
 
-  passthru.updateScript = unstableGitUpdater { };
+  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
   __structuredAttrs = true;
   strictDeps = true;
 
