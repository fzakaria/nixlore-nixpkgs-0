From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] orc: specify meta.identifiers.cpeParts
Date: Sat, 29 Aug 2026 13:09:11 +0000
Message-ID: <557688.patch.066745135216@nixpkgs.nixlore.dev>
In-Reply-To: <557688@nixpkgs.nixlore.dev>
References: <557688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557688/commits/06674513521628b353a33c697cb9cd5d708fd91b
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orc/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/or/orc/package.nix b/pkgs/by-name/or/orc/package.nix
index 3b051a42f506..65ce5974e3c4 100644
--- a/pkgs/by-name/or/orc/package.nix
+++ b/pkgs/by-name/or/orc/package.nix
@@ -91,6 +91,7 @@ stdenv.mkDerivation (finalAttrs: {
       bsd3
       bsd2
     ];
+    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "gstreamer" finalAttrs.version;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ tmarkus ];
   };
