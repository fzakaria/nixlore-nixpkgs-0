From: "sharno" <sharnoby3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] pkgs/by-name/za/zagel: satisfy treefmt layout
Date: Wed, 25 Feb 2026 04:23:24 +0000
Message-ID: <493906.patch.9ea937e10c40@nixpkgs.nixlore.dev>
In-Reply-To: <493906@nixpkgs.nixlore.dev>
References: <493906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493906/commits/9ea937e10c40b93b921e674868fe4279be312299
X-GitHub-Login: sharno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zagel/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/za/zagel/package.nix b/pkgs/by-name/za/zagel/package.nix
index 1ed5ea9afdb1..dfac4fadb07f 100644
--- a/pkgs/by-name/za/zagel/package.nix
+++ b/pkgs/by-name/za/zagel/package.nix
@@ -37,7 +37,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libxkbcommon
     libxrandr
     wayland
-  ] ++ lib.optionals stdenv.hostPlatform.isLinux [ udev ];
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ udev ];
 
   meta = {
     description = "Desktop REST workbench with .http/.env collections and persisted state.";
