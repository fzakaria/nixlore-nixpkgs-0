From: "Clara Rostock" <clara@complexvector.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] age-plugin-fido2prf: refactor (add __structuredAttrs)
Date: Sat, 14 Mar 2026 20:21:28 +0000
Message-ID: <499912.patch.629926730cc1@nixpkgs.nixlore.dev>
In-Reply-To: <499912@nixpkgs.nixlore.dev>
References: <499912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499912/commits/629926730cc1756d53d4542e18aab33b2df224a5
X-GitHub-Login: claraphyll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ag/age-plugin-fido2prf/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ag/age-plugin-fido2prf/package.nix b/pkgs/by-name/ag/age-plugin-fido2prf/package.nix
index 8802039bfb8f..a12a382240b9 100644
--- a/pkgs/by-name/ag/age-plugin-fido2prf/package.nix
+++ b/pkgs/by-name/ag/age-plugin-fido2prf/package.nix
@@ -33,4 +33,5 @@ buildGoModule (finalAttrs: {
     maintainers = with lib.maintainers; [ claraphyll ];
     mainProgram = "age-plugin-fido2prf";
   };
+  __structuredAttrs = true;
 })
