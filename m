From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] rtkit: adopt
Date: Sat, 03 Jan 2026 14:32:11 +0000
Message-ID: <476610.patch.f168bef69ed2@nixpkgs.nixlore.dev>
In-Reply-To: <476610@nixpkgs.nixlore.dev>
References: <476610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476610/commits/f168bef69ed2d9976c7a3f1a1a195ede944a52fe
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c4e897a57bee7f7733cd7eecfec92877d10939dc)
---
 pkgs/by-name/rt/rtkit/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/rt/rtkit/package.nix b/pkgs/by-name/rt/rtkit/package.nix
index 05d51c6be7eb..7d68afddccfd 100644
--- a/pkgs/by-name/rt/rtkit/package.nix
+++ b/pkgs/by-name/rt/rtkit/package.nix
@@ -70,5 +70,6 @@ stdenv.mkDerivation (finalAttrs: {
       mit
     ];
     platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.Gliczy ];
   };
 })
