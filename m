From: "Onikmani" <onikmani@example.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] max: enable strict deps and structured attrs
Date: Wed, 12 Aug 2026 22:20:06 +0000
Message-ID: <552048.patch.c8ffe0b203fe@nixpkgs.nixlore.dev>
In-Reply-To: <552048@nixpkgs.nixlore.dev>
References: <552048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552048/commits/c8ffe0b203fea4929d57b697a2d43bb5b578738c
X-GitHub-Login: onikmani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/max/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ma/max/package.nix b/pkgs/by-name/ma/max/package.nix
index e12327e445ba..321a2364056d 100644
--- a/pkgs/by-name/ma/max/package.nix
+++ b/pkgs/by-name/ma/max/package.nix
@@ -154,6 +154,8 @@ let
 in
 stdenvNoCC.mkDerivation {
   pname = "max";
+  strictDeps = true;
+  __structuredAttrs = true;
   inherit version;
 
   dontUnpack = true;
