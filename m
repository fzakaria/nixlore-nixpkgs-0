From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] termpaint: set pname
Date: Sun, 01 Feb 2026 12:32:29 +0000
Message-ID: <485920.patch.afa51717eacb@nixpkgs.nixlore.dev>
In-Reply-To: <485920@nixpkgs.nixlore.dev>
References: <485920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485920/commits/afa51717eacb06a5bb9274c6bcbe16a57abd2713
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/termpaint/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/termpaint/package.nix b/pkgs/by-name/te/termpaint/package.nix
index e4fe01bb4a19..cb2dc6335806 100644
--- a/pkgs/by-name/te/termpaint/package.nix
+++ b/pkgs/by-name/te/termpaint/package.nix
@@ -8,7 +8,7 @@
   python3,
 }:
 stdenv.mkDerivation (final: {
-  name = "termpaint";
+  pname = "termpaint";
   version = "0.3.1";
 
   src = fetchFromGitHub {
