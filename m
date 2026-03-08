From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sidplayfp: Ignore alpha releases, take 2
Date: Sun, 08 Mar 2026 12:08:18 +0000
Message-ID: <497883.patch.d62834064b56@nixpkgs.nixlore.dev>
In-Reply-To: <497883@nixpkgs.nixlore.dev>
References: <497883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497883/commits/d62834064b56b7a5a03369f2ee08d75e3098b14b
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sidplayfp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/sidplayfp/package.nix b/pkgs/by-name/si/sidplayfp/package.nix
index bc7e32127c39..ee3921edd4fb 100644
--- a/pkgs/by-name/si/sidplayfp/package.nix
+++ b/pkgs/by-name/si/sidplayfp/package.nix
@@ -72,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
     };
     updateScript = gitUpdater {
       rev-prefix = "v";
-      ignoredVersions = "(a|rc)$";
+      ignoredVersions = "(a|rc)";
     };
   };
 
