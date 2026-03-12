From: "notawyvern" <218308804+notawyvern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] whitespace guidelines...
Date: Thu, 12 Mar 2026 14:23:06 +0000
Message-ID: <499277.patch.a9e572fad3fe@nixpkgs.nixlore.dev>
In-Reply-To: <499277@nixpkgs.nixlore.dev>
References: <499277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499277/commits/a9e572fad3fe6709b8846adcc74d037aee30c8a0
X-GitHub-Login: notawyvern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spotube/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sp/spotube/package.nix b/pkgs/by-name/sp/spotube/package.nix
index e562819a49f2..cbbe32811ea9 100644
--- a/pkgs/by-name/sp/spotube/package.nix
+++ b/pkgs/by-name/sp/spotube/package.nix
@@ -22,7 +22,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "spotube";
-  version = "5.1.1";
+  version = "5.1.1"; 
 
   src = finalAttrs.passthru.sources.${stdenv.hostPlatform.system};
 
