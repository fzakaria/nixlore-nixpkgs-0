From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] upspin: unstable-2023-02-05 -> 0.1.0
Date: Wed, 19 Aug 2026 12:34:41 +0000
Message-ID: <554288.patch.6ba4f16414c2@nixpkgs.nixlore.dev>
In-Reply-To: <554288@nixpkgs.nixlore.dev>
References: <554288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554288/commits/6ba4f16414c285822f0164c05a7af037c19c4be6
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/up/upspin/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/up/upspin/package.nix b/pkgs/by-name/up/upspin/package.nix
index cc0908818cfe..b49a6d9f7e5c 100644
--- a/pkgs/by-name/up/upspin/package.nix
+++ b/pkgs/by-name/up/upspin/package.nix
@@ -6,7 +6,7 @@
 
 buildGoModule {
   pname = "upspin";
-  version = "unstable-2023-02-05";
+  version = "0.1.0";
 
   src = fetchFromGitHub {
     owner = "upspin";
