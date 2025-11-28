From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] helix: remove maintainer
Date: Fri, 28 Nov 2025 22:24:51 +0000
Message-ID: <466080.patch.0ad56d9f7816@nixpkgs.nixlore.dev>
In-Reply-To: <466080@nixpkgs.nixlore.dev>
References: <466080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466080/commits/0ad56d9f781607bfdf2ec3f863a5fbdc1dbad9db
X-GitHub-Login: DomagojAlaber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/helix/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/he/helix/package.nix b/pkgs/by-name/he/helix/package.nix
index aadb208723c4..c4ba2f0f3634 100644
--- a/pkgs/by-name/he/helix/package.nix
+++ b/pkgs/by-name/he/helix/package.nix
@@ -72,7 +72,6 @@ rustPlatform.buildRustPackage (final: {
     maintainers = with lib.maintainers; [
       danth
       yusdacra
-      zowoq
     ];
   };
 })
