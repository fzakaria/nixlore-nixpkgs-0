From: "JD Flamm" <judsonwebdesign@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deadbeef: enable aarch64-linux
Date: Mon, 19 Oct 2026 19:52:47 +0000
Message-ID: <576089.patch.fbc71d60f3f6@nixpkgs.nixlore.dev>
In-Reply-To: <576089@nixpkgs.nixlore.dev>
References: <576089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576089/commits/fbc71d60f3f65e3d19b2c8003f60ee0089dbf1f7
X-GitHub-Login: Triforcey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deadbeef/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/de/deadbeef/package.nix b/pkgs/by-name/de/deadbeef/package.nix
index 1d3eb00d4dee..7c4ddb9d5188 100644
--- a/pkgs/by-name/de/deadbeef/package.nix
+++ b/pkgs/by-name/de/deadbeef/package.nix
@@ -162,6 +162,7 @@ clangStdenv.mkDerivation (finalAttrs: {
       "x86_64-linux"
       "i686-linux"
       "riscv64-linux"
+      "aarch64-linux"
     ];
     maintainers = [ ];
   };
