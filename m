From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitwatch: set pname
Date: Sun, 01 Feb 2026 11:34:29 +0000
Message-ID: <485904.patch.3e1a5cff3c46@nixpkgs.nixlore.dev>
In-Reply-To: <485904@nixpkgs.nixlore.dev>
References: <485904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485904/commits/3e1a5cff3c46e5633a9b486fb38a31fcce647079
X-GitHub-Login: Sigmanificient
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
