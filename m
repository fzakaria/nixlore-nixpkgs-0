From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inetutils: split info & man outputs
Date: Fri, 30 Jan 2026 13:56:23 +0000
Message-ID: <485337.patch.5b1d3bccf749@nixpkgs.nixlore.dev>
In-Reply-To: <485337@nixpkgs.nixlore.dev>
References: <485337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485337/commits/5b1d3bccf749767cf1d57b5f8c5a2f3d6d0ebf8c
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inetutils/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/in/inetutils/package.nix b/pkgs/by-name/in/inetutils/package.nix
index 4fcc9c952c69..9a9ea2185d10 100644
--- a/pkgs/by-name/in/inetutils/package.nix
+++ b/pkgs/by-name/in/inetutils/package.nix
@@ -23,6 +23,8 @@ stdenv.mkDerivation rec {
   outputs = [
     "out"
     "apparmor"
+    "info"
+    "man"
   ];
 
   patches = [
