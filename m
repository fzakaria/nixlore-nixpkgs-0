From: "Justin Chen" <42143810+StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] prettier{,-unwrapped}: add starryreverie as maintainer
Date: Tue, 25 Aug 2026 03:15:08 +0000
Message-ID: <556296.patch.97307a156365@nixpkgs.nixlore.dev>
In-Reply-To: <556296@nixpkgs.nixlore.dev>
References: <556296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556296/commits/97307a156365145b88c5a02d974d7e89c8ea6c17
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prettier-unwrapped/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pr/prettier-unwrapped/package.nix b/pkgs/by-name/pr/prettier-unwrapped/package.nix
index e48dc0284951..5d57bbcc38f8 100644
--- a/pkgs/by-name/pr/prettier-unwrapped/package.nix
+++ b/pkgs/by-name/pr/prettier-unwrapped/package.nix
@@ -145,6 +145,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       l0b0
       S0AndS0
+      starryreverie
     ];
   };
 })
