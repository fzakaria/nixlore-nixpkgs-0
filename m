From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubetrim: set pname
Date: Sun, 01 Feb 2026 01:06:54 +0000
Message-ID: <485785.patch.92613657fcf9@nixpkgs.nixlore.dev>
In-Reply-To: <485785@nixpkgs.nixlore.dev>
References: <485785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485785/commits/92613657fcf90a76b6679907a32561918612a0af
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubetrim/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ku/kubetrim/package.nix b/pkgs/by-name/ku/kubetrim/package.nix
index 7c859b37b844..3bfbe559f757 100644
--- a/pkgs/by-name/ku/kubetrim/package.nix
+++ b/pkgs/by-name/ku/kubetrim/package.nix
@@ -5,7 +5,7 @@
 }:
 
 buildGoModule rec {
-  name = "kubetrim";
+  pname = "kubetrim";
   version = "0.0.1";
 
   src = fetchFromGitHub {
