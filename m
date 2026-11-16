From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fmt_{9,10,11,12}: enable strictDeps
Date: Mon, 16 Nov 2026 18:14:15 +0000
Message-ID: <589113.patch.1b59d4489a8b@nixpkgs.nixlore.dev>
In-Reply-To: <589113@nixpkgs.nixlore.dev>
References: <589113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589113/commits/1b59d4489a8b65c1e0fdb4e0b3b6be8f0a0769ff
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/fmt/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/fmt/default.nix b/pkgs/development/libraries/fmt/default.nix
index fdbfdc4eb859..bd49d0b8e424 100644
--- a/pkgs/development/libraries/fmt/default.nix
+++ b/pkgs/development/libraries/fmt/default.nix
@@ -40,6 +40,8 @@ let
 
       nativeBuildInputs = [ cmake ];
 
+      strictDeps = true;
+
       cmakeFlags = [ (lib.cmakeBool "BUILD_SHARED_LIBS" enableShared) ];
 
       doCheck = true;
