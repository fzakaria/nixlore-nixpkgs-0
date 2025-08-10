From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] spandsp3: nixfmt
Date: Sun, 10 Aug 2025 10:36:09 +0000
Message-ID: <432489.patch.44ba17565f8e@nixpkgs.nixlore.dev>
In-Reply-To: <432489@nixpkgs.nixlore.dev>
References: <432489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432489/commits/44ba17565f8e56f8742adcc560ac612d9da3ef7d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops.
---
 pkgs/development/libraries/spandsp/3.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/spandsp/3.nix b/pkgs/development/libraries/spandsp/3.nix
index b41a9085e618..77126a7c4cee 100644
--- a/pkgs/development/libraries/spandsp/3.nix
+++ b/pkgs/development/libraries/spandsp/3.nix
@@ -13,7 +13,7 @@
     sha256 = "03w0s99y3zibi5fnvn8lk92dggfgrr0mz5255745jfbz28b2d5y7";
   };
 
-  propagatedBuildInputs = previousAttrs.propagatedBuildInputs or [] ++ [
+  propagatedBuildInputs = previousAttrs.propagatedBuildInputs or [ ] ++ [
     libjpeg
   ];
 })
