From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linyaps-box: 2.3.5 -> 2.3.6
Date: Fri, 27 Nov 2026 08:09:39 +0000
Message-ID: <594009.patch.5dee6962daec@nixpkgs.nixlore.dev>
In-Reply-To: <594009@nixpkgs.nixlore.dev>
References: <594009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594009/commits/5dee6962daec1c2dd4bc0518d06b700f7f3245aa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linyaps-box/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/linyaps-box/package.nix b/pkgs/by-name/li/linyaps-box/package.nix
index 246c34f65c62..26de14781633 100644
--- a/pkgs/by-name/li/linyaps-box/package.nix
+++ b/pkgs/by-name/li/linyaps-box/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "linyaps-box";
-  version = "2.3.5";
+  version = "2.3.6";
 
   src = fetchFromGitHub {
     owner = "OpenAtom-Linyaps";
     repo = "linyaps-box";
     rev = finalAttrs.version;
-    hash = "sha256-UqTgunWXBg4Qgk3qLDTZxfr95HeZ+D27cE0xuXoX1xg=";
+    hash = "sha256-a6CaQNvpI4YpJUorzliOludeOE1uOkg5jz5MkpUfIFY=";
   };
 
   nativeBuildInputs = [
