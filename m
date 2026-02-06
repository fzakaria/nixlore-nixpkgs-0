From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add davinci42
Date: Fri, 06 Feb 2026 13:27:11 +0000
Message-ID: <487619.patch.153c1737fe4f@nixpkgs.nixlore.dev>
In-Reply-To: <487619@nixpkgs.nixlore.dev>
References: <487619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487619/commits/153c1737fe4f4e3b5d23a226bf5fd092e958f19f
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Dan Xin <davinci42.cn@gmail.com>
---
 maintainers/maintainer-list.nix   | 6 ++++++
 pkgs/by-name/cr/crush/package.nix | 1 +
 2 files changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3c60e66f9aa1..cbe97ed40f75 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6100,6 +6100,12 @@
     githubId = 98460960;
     email = "david.weisse@gmx.net";
   };
+  davinci42 = {
+    name = "Dan Xin";
+    github = "davinci42";
+    githubId = 4347318;
+    email = "davinci42.cn@gmail.com";
+  };
   davisrichard437 = {
     email = "davisrichard437@gmail.com";
     github = "davisrichard437";
diff --git a/pkgs/by-name/cr/crush/package.nix b/pkgs/by-name/cr/crush/package.nix
index 7175f27d524e..7c0d06dfd0ed 100644
--- a/pkgs/by-name/cr/crush/package.nix
+++ b/pkgs/by-name/cr/crush/package.nix
@@ -54,6 +54,7 @@ buildGoModule (finalAttrs: {
     maintainers = with lib.maintainers; [
       x123
       malik
+      davinci42
     ];
     mainProgram = "crush";
   };
