From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-generate-from-cpan-3: add license
Date: Thu, 10 Sep 2026 23:02:03 +0000
Message-ID: <562018.patch.515c8226864a@nixpkgs.nixlore.dev>
In-Reply-To: <562018@nixpkgs.nixlore.dev>
References: <562018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562018/commits/515c8226864a441d72eccd87a7177a69add431e8
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/nix-generate-from-cpan.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/maintainers/scripts/nix-generate-from-cpan.nix b/maintainers/scripts/nix-generate-from-cpan.nix
index b362b2d16c7b..d30d66f07989 100644
--- a/maintainers/scripts/nix-generate-from-cpan.nix
+++ b/maintainers/scripts/nix-generate-from-cpan.nix
@@ -32,5 +32,6 @@ stdenv.mkDerivation {
     description = "Utility to generate a Nix expression for a Perl package from CPAN";
     mainProgram = "nix-generate-from-cpan";
     platforms = lib.platforms.unix;
+    license = lib.licenses.mit;
   };
 }
