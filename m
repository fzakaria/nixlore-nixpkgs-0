From: "Malik" <abdelmalik.najhi@stud.hs-kempten.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] lean4: remove unused argument
Date: Sat, 17 Oct 2026 16:16:52 +0000
Message-ID: <575317.patch.d20c388674aa@nixpkgs.nixlore.dev>
In-Reply-To: <575317@nixpkgs.nixlore.dev>
References: <575317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575317/commits/d20c388674aa735d701663488a10d439b3807bec
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lean4/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/le/lean4/package.nix b/pkgs/by-name/le/lean4/package.nix
index 05cad17ceadb..8eeaa1eb0111 100644
--- a/pkgs/by-name/le/lean4/package.nix
+++ b/pkgs/by-name/le/lean4/package.nix
@@ -4,7 +4,6 @@
   cmake,
   cctools,
   fetchFromGitHub,
-  fetchpatch,
   gitMinimal,
   gmp,
   cadical,
