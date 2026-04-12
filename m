From: "Theo Paris" <theo@theoparis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pkgs/top-level: add picolibc
Date: Sun, 12 Apr 2026 06:32:08 +0000
Message-ID: <509186.patch.07961173499e@nixpkgs.nixlore.dev>
In-Reply-To: <509186@nixpkgs.nixlore.dev>
References: <509186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509186/commits/07961173499ee75e8c6124f8cfda8f847c2c160b
X-GitHub-Login: theoparis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Theo Paris <theo@theoparis.com>
Change-Id: I0f075d86b07d6982d4921872bf3c95a06a6a6964
---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index be53ca9cdc80..45aff15362c3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6382,6 +6382,8 @@ with pkgs;
       relibc
     else if libc == "llvm" then
       llvmPackages_20.libc
+    else if libc == "picolibc" then
+      picolibc
     else
       throw "Unknown libc ${libc}";
 
