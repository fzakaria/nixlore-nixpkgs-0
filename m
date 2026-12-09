From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fooyin: 0.15.1 -> 0.16.0
Date: Wed, 09 Dec 2026 16:53:48 +0000
Message-ID: <599925.patch.755d0a8b8b1b@nixpkgs.nixlore.dev>
In-Reply-To: <599925@nixpkgs.nixlore.dev>
References: <599925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599925/commits/755d0a8b8b1b9627c8d53b3b27819386ca6cc483
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fooyin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fo/fooyin/package.nix b/pkgs/by-name/fo/fooyin/package.nix
index 8940c594497c..994fe3a53b67 100644
--- a/pkgs/by-name/fo/fooyin/package.nix
+++ b/pkgs/by-name/fo/fooyin/package.nix
@@ -40,13 +40,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fooyin";
-  version = "0.15.1";
+  version = "0.16.0";
 
   src = fetchFromGitHub {
     owner = "fooyin";
     repo = "fooyin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ttMJyY5+h+z0BxrK5bajgMoFdKrJSmChI4u0m/AeulI=";
+    hash = "sha256-U+L1kJW3YqK2WWl5HErEKMqUYFXiHDaRV6g+ACyC3qA=";
   };
 
   __structuredAttrs = true;
