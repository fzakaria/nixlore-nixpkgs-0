From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] x16-rom: disable nixpkgs-update
Date: Tue, 03 Feb 2026 23:44:21 +0000
Message-ID: <486757.patch.29a4238c7f22@nixpkgs.nixlore.dev>
In-Reply-To: <486757@nixpkgs.nixlore.dev>
References: <486757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486757/commits/29a4238c7f22e043fb910527c7989249e78917f1
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/x1/x16/rom.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/x1/x16/rom.nix b/pkgs/by-name/x1/x16/rom.nix
index 2738c0378e4b..9f291b5d9a95 100644
--- a/pkgs/by-name/x1/x16/rom.nix
+++ b/pkgs/by-name/x1/x16/rom.nix
@@ -11,6 +11,7 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "x16-rom";
   version = "48";
+  # nixpkgs-update: no auto update
 
   src = fetchFromGitHub {
     owner = "X16Community";
