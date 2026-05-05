From: "Arthur Ficial" <arti.ficial@fullstackoptimization.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] apfel-llm: add trailing newline to satisfy treefmt
Date: Tue, 05 May 2026 21:26:44 +0000
Message-ID: <517031.patch.a711430fa945@nixpkgs.nixlore.dev>
In-Reply-To: <517031@nixpkgs.nixlore.dev>
References: <517031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517031/commits/a711430fa945a662b6f31f9d6090e948e592302f
X-GitHub-Login: Arthur-Ficial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apfel-llm/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ap/apfel-llm/package.nix b/pkgs/by-name/ap/apfel-llm/package.nix
index 79858b0a705d..6e1b99d84a80 100644
--- a/pkgs/by-name/ap/apfel-llm/package.nix
+++ b/pkgs/by-name/ap/apfel-llm/package.nix
@@ -50,4 +50,4 @@ stdenv.mkDerivation (finalAttrs: {
       lib.sourceTypes.binaryNativeCode
     ];
   };
-})
\ No newline at end of file
+})
