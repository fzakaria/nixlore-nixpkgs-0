From: "Inkbottle007" <20343879+inkbottle007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.kwallet: use gpgmepp for GPG wallet support
Date: Mon, 02 Feb 2026 06:19:38 +0000
Message-ID: <486171.patch.6318b0b9d522@nixpkgs.nixlore.dev>
In-Reply-To: <486171@nixpkgs.nixlore.dev>
References: <486171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486171/commits/6318b0b9d522adfbab19459d7e36a54713a24f0f
X-GitHub-Login: Inkbottle007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/frameworks/kwallet/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/kde/frameworks/kwallet/default.nix b/pkgs/kde/frameworks/kwallet/default.nix
index 6f78a1b9d4fe..e4861cbbeec0 100644
--- a/pkgs/kde/frameworks/kwallet/default.nix
+++ b/pkgs/kde/frameworks/kwallet/default.nix
@@ -1,7 +1,7 @@
 {
   mkKdeDerivation,
   pkg-config,
-  gpgme,
+  gpgmepp,
   libgcrypt,
   libsecret,
   kdoctools,
@@ -14,7 +14,7 @@ mkKdeDerivation {
   ];
 
   extraBuildInputs = [
-    gpgme
+    gpgmepp
     libgcrypt
     libsecret
     kdoctools
