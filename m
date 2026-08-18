From: "Conor" <conorboyle07@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vowpal-wabbit: fix build
Date: Tue, 18 Aug 2026 19:09:36 +0000
Message-ID: <554024.patch.1da998d76805@nixpkgs.nixlore.dev>
In-Reply-To: <554024@nixpkgs.nixlore.dev>
References: <554024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554024/commits/1da998d76805e2820f8212d6e95598b6e5b11496
X-GitHub-Login: chocoblocko9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/vowpal-wabbit/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/vo/vowpal-wabbit/package.nix b/pkgs/by-name/vo/vowpal-wabbit/package.nix
index 3d7b47f1606f..8083986d2e27 100644
--- a/pkgs/by-name/vo/vowpal-wabbit/package.nix
+++ b/pkgs/by-name/vo/vowpal-wabbit/package.nix
@@ -5,6 +5,7 @@
   cmake,
   boost,
   eigen,
+  fmt_11,
   gtest,
   help2man,
   rapidjson,
@@ -41,6 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    fmt_11
     boost
     eigen
     rapidjson
