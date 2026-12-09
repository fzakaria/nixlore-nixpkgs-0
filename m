From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xterm: enable structuredAttrs
Date: Wed, 09 Dec 2026 21:59:22 +0000
Message-ID: <600042.patch.451991efaac0@nixpkgs.nixlore.dev>
In-Reply-To: <600042@nixpkgs.nixlore.dev>
References: <600042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600042/commits/451991efaac0aa388cc2de04ae9c8ca65133899c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xt/xterm/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/xt/xterm/package.nix b/pkgs/by-name/xt/xterm/package.nix
index a2e80184a79c..46c6392005af 100644
--- a/pkgs/by-name/xt/xterm/package.nix
+++ b/pkgs/by-name/xt/xterm/package.nix
@@ -118,6 +118,8 @@ stdenv.mkDerivation (finalAttrs: {
     };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Terminal emulator for the X Window System";
     longDescription = ''
