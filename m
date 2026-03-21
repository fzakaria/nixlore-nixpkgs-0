From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] unixodbc: fix pname
Date: Sat, 21 Mar 2026 14:58:21 +0000
Message-ID: <501962.patch.af0e53168682@nixpkgs.nixlore.dev>
In-Reply-To: <501962@nixpkgs.nixlore.dev>
References: <501962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501962/commits/af0e53168682d619819cddf6759d5ce1d214777a
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unixodbc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/un/unixodbc/package.nix b/pkgs/by-name/un/unixodbc/package.nix
index 9048b27d4ab8..3a1c4f6bc93c 100644
--- a/pkgs/by-name/un/unixodbc/package.nix
+++ b/pkgs/by-name/un/unixodbc/package.nix
@@ -5,7 +5,7 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  pname = "unixobcd";
+  pname = "unixodbc";
   version = "2.3.12";
 
   # TODO: build from source https://github.com/lurcher/unixODBC
