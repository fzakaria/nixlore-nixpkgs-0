From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-bisect: 0.4.1-unstable-2024-04-19 -> 0.4.1
Date: Fri, 22 Aug 2025 08:54:05 +0000
Message-ID: <435828.patch.20d1395e2e6d@nixpkgs.nixlore.dev>
In-Reply-To: <435828@nixpkgs.nixlore.dev>
References: <435828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435828/commits/20d1395e2e6d6aaa4d8424de8497fca6d253ff70
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-bisect/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nix-bisect/package.nix b/pkgs/by-name/ni/nix-bisect/package.nix
index 1e4873227e62..b59bd7b3fa2c 100644
--- a/pkgs/by-name/ni/nix-bisect/package.nix
+++ b/pkgs/by-name/ni/nix-bisect/package.nix
@@ -6,7 +6,7 @@
 
 let
   pname = "nix-bisect";
-  version = "0.4.1-unstable-2024-04-19";
+  version = "0.4.1";
 in
 python3.pkgs.buildPythonApplication {
   inherit pname version;
