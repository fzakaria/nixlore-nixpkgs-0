From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libraw: specify meta.identifiers.cpeParts
Date: Mon, 05 Oct 2026 11:23:24 +0000
Message-ID: <570475.patch.562a1f82684e@nixpkgs.nixlore.dev>
In-Reply-To: <570475@nixpkgs.nixlore.dev>
References: <570475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570475/commits/562a1f82684efa41aee080fba355c2a57da4f795
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libraw/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/libraw/package.nix b/pkgs/by-name/li/libraw/package.nix
index 18b3ebe86de4..b1d4adafecc1 100644
--- a/pkgs/by-name/li/libraw/package.nix
+++ b/pkgs/by-name/li/libraw/package.nix
@@ -63,5 +63,6 @@ stdenv.mkDerivation (finalAttrs: {
       "libraw"
       "libraw_r"
     ];
+    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "libraw" finalAttrs.version;
   };
 })
