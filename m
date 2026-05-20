From: "Wes Payne" <noblepayne@noblepayne.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] x32edit, m32edit: fix source URLs after upstream website migration
Date: Wed, 20 May 2026 04:40:06 +0000
Message-ID: <522141.patch.54fba0f92d71@nixpkgs.nixlore.dev>
In-Reply-To: <522141@nixpkgs.nixlore.dev>
References: <522141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522141/commits/54fba0f92d7133262d4deb604c942c5610ae180e
X-GitHub-Login: noblepayne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #521002.
---
 pkgs/applications/audio/midas/m32edit.nix | 4 ++--
 pkgs/applications/audio/midas/x32edit.nix | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/audio/midas/m32edit.nix b/pkgs/applications/audio/midas/m32edit.nix
index 9d3ba9a15347..70d4aa7a6cb7 100644
--- a/pkgs/applications/audio/midas/m32edit.nix
+++ b/pkgs/applications/audio/midas/m32edit.nix
@@ -6,8 +6,8 @@ callPackage ./generic.nix (
     brand = "Midas";
     type = "M32";
     version = "4.4.1";
-    url = "https://cdn.mediavalet.com/aunsw/musictribe/Yd1JkAyxqUeqIxoRM0lWWw/uwBe453FiEKSpqZzdjvYpQ/Original/${type}-Edit_LINUX_${version}.tar.gz";
+    url = "https://cdn-media.empowertribe.com/9ba5bed1bc7a427cb96cef8aeb49f097/${type}-Edit_LINUX_${version}.tar.gz";
     hash = "sha256-cEva2Brxo7zm3qppO+BtYIlUqV9t69j+8f6g94C4i3c=";
-    homepage = "https://www.midasconsoles.com/series.html?category=R-MIDAS-M32SERIES";
+    homepage = "https://www.midasconsoles.com/en/products/0603-AEO";
   }
 )
diff --git a/pkgs/applications/audio/midas/x32edit.nix b/pkgs/applications/audio/midas/x32edit.nix
index d6da8b4df8f3..a202444b56d1 100644
--- a/pkgs/applications/audio/midas/x32edit.nix
+++ b/pkgs/applications/audio/midas/x32edit.nix
@@ -6,8 +6,8 @@ callPackage ./generic.nix (
     brand = "Behringer";
     type = "X32";
     version = "4.4.1";
-    url = "https://cdn.mediavalet.com/aunsw/musictribe/6-vOpP2lRkyNSDXgZEUbQA/FyIw4jc3bk60nseai05MBQ/Original/${type}-Edit_LINUX_${version}.tar.gz";
+    url = "https://cdn-media.empowertribe.com/23b991ede2e6473d916c7ac56f53d71d/${type}-Edit_LINUX_${version}.tar.gz";
     hash = "sha256-HrSPDWnWF2s1U8Khj6VnLptPdcMVyTivewWAIIdArMc=";
-    homepage = "https://www.behringer.com/product.html?modelCode=0603-ACE";
+    homepage = "https://www.behringer.com/en/products/0603-ACE";
   }
 )
