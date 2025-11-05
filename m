From: "Alessandro Di Federico" <ale.nix@clearmind.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] all-packages: drop reference to obsolete uclibc package in favor of uclibc-ng
Date: Wed, 05 Nov 2025 20:43:09 +0000
Message-ID: <458935.patch.9511eb033bb0@nixpkgs.nixlore.dev>
In-Reply-To: <458935@nixpkgs.nixlore.dev>
References: <458935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458935/commits/9511eb033bb00a6553549afd0e8161463972ffa6
X-GitHub-Login: aleclearmind
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f113948d81c3..9012cd3a963f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6993,7 +6993,7 @@ with pkgs;
     else if libc == "bionic" then
       bionic
     else if libc == "uclibc" then
-      uclibc
+      uclibc-ng
     else if libc == "avrlibc" then
       avrlibc
     else if libc == "newlib" && stdenv.hostPlatform.isMsp430 then
