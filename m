From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] skawarePackages.buildManPages: fetch from new upstream
Date: Fri, 06 Mar 2026 11:50:08 +0000
Message-ID: <497189.patch.e0ab32c2a890@nixpkgs.nixlore.dev>
In-Reply-To: <497189@nixpkgs.nixlore.dev>
References: <497189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497189/commits/e0ab32c2a8903beef5a700b747aff696a971bebc
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See <https://skarnet.org/lists/skaware/2244.html>.
---
 pkgs/development/skaware-packages/build-skaware-man-pages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/skaware-packages/build-skaware-man-pages.nix b/pkgs/development/skaware-packages/build-skaware-man-pages.nix
index d5c5d8632aab..f561d9d9ef74 100644
--- a/pkgs/development/skaware-packages/build-skaware-man-pages.nix
+++ b/pkgs/development/skaware-packages/build-skaware-man-pages.nix
@@ -18,7 +18,7 @@
   # : license
   license ? lib.licenses.isc,
   # : string
-  owner ? "~flexibeast",
+  owner ? "~humm",
   # : string
   rev ? "v${version}",
 }:
