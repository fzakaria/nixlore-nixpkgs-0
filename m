From: "midischwarz12" <midischwarz@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nh,nh-unwrapped: add midischwarz12 maintainer
Date: Sun, 30 Nov 2025 01:19:07 +0000
Message-ID: <466437.patch.788d0991a6c5@nixpkgs.nixlore.dev>
In-Reply-To: <466437@nixpkgs.nixlore.dev>
References: <466437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466437/commits/788d0991a6c5ec5ae29863615e9e94f87352d957
X-GitHub-Login: midischwarz12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nh/nh-unwrapped/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/nh/nh-unwrapped/package.nix b/pkgs/by-name/nh/nh-unwrapped/package.nix
index 862d32fd7960..7f1ab2a2f226 100644
--- a/pkgs/by-name/nh/nh-unwrapped/package.nix
+++ b/pkgs/by-name/nh/nh-unwrapped/package.nix
@@ -57,6 +57,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       NotAShelf
       viperML
+      midischwarz12
     ];
   };
 })
