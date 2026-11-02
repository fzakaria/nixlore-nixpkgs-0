From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] acme-dns: removed outdated broken flag for Darwin
Date: Mon, 02 Nov 2026 18:20:19 +0000
Message-ID: <582342.patch.844091c74a1b@nixpkgs.nixlore.dev>
In-Reply-To: <582342@nixpkgs.nixlore.dev>
References: <582342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582342/commits/844091c74a1b23f3850a4b9e91a4c6bd76cdec19
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/acme-dns/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ac/acme-dns/package.nix b/pkgs/by-name/ac/acme-dns/package.nix
index 52531d21e63e..9cc3049b623f 100644
--- a/pkgs/by-name/ac/acme-dns/package.nix
+++ b/pkgs/by-name/ac/acme-dns/package.nix
@@ -33,7 +33,5 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ emilylange ];
     mainProgram = "acme-dns";
-    # Tests time out on darwin.
-    broken = stdenv.hostPlatform.isDarwin;
   };
 })
