From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] acl: `strictDeps`, `__structuredAttrs`, `enableParallelBuilding`
Date: Fri, 12 Jun 2026 23:30:11 +0000
Message-ID: <531185.patch.7661bd9f8cee@nixpkgs.nixlore.dev>
In-Reply-To: <531185@nixpkgs.nixlore.dev>
References: <531185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531185/commits/7661bd9f8cee33b387bbb9f18cba6aeeea76a847
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not change the output (modulo path)
---
 pkgs/development/libraries/acl/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/acl/default.nix b/pkgs/development/libraries/acl/default.nix
index 477e69555871..3397e6e27a14 100644
--- a/pkgs/development/libraries/acl/default.nix
+++ b/pkgs/development/libraries/acl/default.nix
@@ -28,6 +28,10 @@ stdenv.mkDerivation (finalAttrs: {
     "doc"
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+  enableParallelBuilding = true;
+
   nativeBuildInputs = [ gettext ];
   buildInputs = [ attr ];
 
