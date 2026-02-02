From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] krita: set pname
Date: Mon, 02 Feb 2026 11:41:48 +0000
Message-ID: <486246.patch.ec7a2391c572@nixpkgs.nixlore.dev>
In-Reply-To: <486246@nixpkgs.nixlore.dev>
References: <486246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486246/commits/ec7a2391c5722817bfc252e276350e1fa3795c5c
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kr/krita/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/kr/krita/package.nix b/pkgs/by-name/kr/krita/package.nix
index cbffba055acc..53a447010169 100644
--- a/pkgs/by-name/kr/krita/package.nix
+++ b/pkgs/by-name/kr/krita/package.nix
@@ -10,7 +10,7 @@
   krita-unwrapped,
 }:
 symlinkJoin {
-  name = lib.replaceStrings [ "-unwrapped" ] [ "" ] krita-unwrapped.name;
+  pname = "krita";
   inherit (krita-unwrapped)
     version
     buildInputs
