From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mighty-mike: fix update script
Date: Mon, 30 Nov 2026 17:17:58 +0000
Message-ID: <595676.patch.c0ebb944b217@nixpkgs.nixlore.dev>
In-Reply-To: <595676@nixpkgs.nixlore.dev>
References: <595676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595676/commits/c0ebb944b2171048e34d377224bc28dfbb1c7e84
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/mi/mighty-mike/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mi/mighty-mike/package.nix b/pkgs/by-name/mi/mighty-mike/package.nix
index d6d9d9a2873e..0b59460c865f 100644
--- a/pkgs/by-name/mi/mighty-mike/package.nix
+++ b/pkgs/by-name/mi/mighty-mike/package.nix
@@ -47,7 +47,7 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
-  passthru.updateScript = unstableGitUpdater { };
+  passthru.updateScript = unstableGitUpdater { tagPrefix = "v"; };
 
   meta = {
     description = "Port of Mighty Mike, a 1995 Macintosh game by Pangea Software, for modern operating systems";
