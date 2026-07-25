From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meh: fix version scheme
Date: Sat, 25 Jul 2026 23:40:08 +0000
Message-ID: <545788.patch.a6c5047f4ff7@nixpkgs.nixlore.dev>
In-Reply-To: <545788@nixpkgs.nixlore.dev>
References: <545788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545788/commits/a6c5047f4ff7ac7898475c1a6e6ccca680b10ff4
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meh/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/me/meh/package.nix b/pkgs/by-name/me/meh/package.nix
index e3b3e0e54b78..ac5a7024224d 100644
--- a/pkgs/by-name/me/meh/package.nix
+++ b/pkgs/by-name/me/meh/package.nix
@@ -11,7 +11,7 @@
 
 stdenv.mkDerivation {
   pname = "meh";
-  version = "unstable-2018-10-22";
+  version = "0.3-unstable-2018-10-22";
 
   src = fetchFromGitHub {
     owner = "jhawthorn";
