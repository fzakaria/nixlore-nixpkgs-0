From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] libcamera: nixfmt
Date: Sun, 08 Feb 2026 18:01:36 +0000
Message-ID: <488406.patch.8eb4be30158c@nixpkgs.nixlore.dev>
In-Reply-To: <488406@nixpkgs.nixlore.dev>
References: <488406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488406/commits/8eb4be30158c05b127b511d831748b282d2daecd
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcamera/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libcamera/package.nix b/pkgs/by-name/li/libcamera/package.nix
index 627fad8c6f42..f393ee46823c 100644
--- a/pkgs/by-name/li/libcamera/package.nix
+++ b/pkgs/by-name/li/libcamera/package.nix
@@ -121,7 +121,8 @@ stdenv.mkDerivation rec {
     # Given that upstream also provides public documentation,
     # we can disable it here.
     "-Ddocumentation=disabled"
-  ] ++ lib.optionals stdenv.hostPlatform.isAarch64 [
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isAarch64 [
     # we don't have tensorflow-lite to build this
     "-Drpi-awb-nn=disabled"
   ];
