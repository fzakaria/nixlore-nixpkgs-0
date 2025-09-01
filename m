From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixVersions.latest: 2_30 -> 2_31
Date: Mon, 01 Sep 2025 20:56:09 +0000
Message-ID: <439326.patch.891c22ac075d@nixpkgs.nixlore.dev>
In-Reply-To: <439326@nixpkgs.nixlore.dev>
References: <439326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439326/commits/891c22ac075d227192329f915d4f82045b339089
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 0ce59e8467bb..3b31adf22ef7 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -192,7 +192,7 @@ lib.makeExtensible (
 
       git = addTests "git" self.nixComponents_git.nix-everything;
 
-      latest = self.nix_2_30;
+      latest = self.nix_2_31;
 
       # Read ./README.md before bumping a major release
       stable = addFallbackPathsCheck self.nix_2_28;
