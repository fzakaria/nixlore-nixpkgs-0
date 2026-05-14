From: "Arthur Ficial" <arti.ficial@fullstackoptimization.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] apfel-llm: add trailing newline (treefmt fix)
Date: Thu, 14 May 2026 19:43:42 +0000
Message-ID: <520183.patch.1fe5a530b506@nixpkgs.nixlore.dev>
In-Reply-To: <520183@nixpkgs.nixlore.dev>
References: <520183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520183/commits/1fe5a530b506a19afb7dca0de7178fccbd31a8a1
X-GitHub-Login: Arthur-Ficial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apfel-llm/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ap/apfel-llm/package.nix b/pkgs/by-name/ap/apfel-llm/package.nix
index fc62c20f563b..5add34488348 100644
--- a/pkgs/by-name/ap/apfel-llm/package.nix
+++ b/pkgs/by-name/ap/apfel-llm/package.nix
@@ -50,4 +50,4 @@ stdenv.mkDerivation (finalAttrs: {
       lib.sourceTypes.binaryNativeCode
     ];
   };
-})
\ No newline at end of file
+})
