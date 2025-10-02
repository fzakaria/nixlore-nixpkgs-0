From: "AsciiMoth" <ascii@moth.contact>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] version: change pname to version-cli
Date: Thu, 02 Oct 2025 12:02:02 +0000
Message-ID: <447980.patch.2f7b5081d1b3@nixpkgs.nixlore.dev>
In-Reply-To: <447980@nixpkgs.nixlore.dev>
References: <447980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447980/commits/2f7b5081d1b3c96dc7a1a7d727d2e4e3424da1e0
X-GitHub-Login: asciimoth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/version/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ve/version/package.nix b/pkgs/by-name/ve/version/package.nix
index dc45f7284051..7e285c6b8ad1 100644
--- a/pkgs/by-name/ve/version/package.nix
+++ b/pkgs/by-name/ve/version/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 buildGoModule rec {
-  pname = "version";
+  pname = "version-cli";
   version = "0.1.0";
 
   src = fetchFromGitHub {
