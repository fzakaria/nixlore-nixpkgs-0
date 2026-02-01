From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] gitwatch: set pname
Date: Sun, 01 Feb 2026 07:41:22 +0000
Message-ID: <485860.patch.808d24dc3f6d@nixpkgs.nixlore.dev>
In-Reply-To: <485860@nixpkgs.nixlore.dev>
References: <485860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485860/commits/808d24dc3f6df186b7b1adb53a3b02a8b97c02a5
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitwatch/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gi/gitwatch/package.nix b/pkgs/by-name/gi/gitwatch/package.nix
index d108fa5ce7e8..0ef9dada2992 100644
--- a/pkgs/by-name/gi/gitwatch/package.nix
+++ b/pkgs/by-name/gi/gitwatch/package.nix
@@ -13,6 +13,7 @@
 }:
 runCommand "gitwatch"
   rec {
+    pname = "gitwatch";
     version = "0.5";
     src = fetchFromGitHub {
       owner = "gitwatch";
