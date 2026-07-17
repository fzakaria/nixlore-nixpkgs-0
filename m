From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: fetchPnpmDeps.fetcherversion -> fetchPnpmDeps.fetcherVersion
Date: Fri, 17 Jul 2026 07:23:00 +0000
Message-ID: <542840.patch.89930d77aaa6@nixpkgs.nixlore.dev>
In-Reply-To: <542840@nixpkgs.nixlore.dev>
References: <542840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542840/commits/89930d77aaa63a2df5a4c069d6f29e215cd93678
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fetchPnpmDeps.fetcherVersion requires `V` instead of `v`
---
 doc/hooks/pnpm.section.md | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/doc/hooks/pnpm.section.md b/doc/hooks/pnpm.section.md
index 58c966a4dbdf..e8871c6c2398 100644
--- a/doc/hooks/pnpm.section.md
+++ b/doc/hooks/pnpm.section.md
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
-    fetcherversion = 4;
+    fetcherVersion = 4;
     hash = lib.fakeHash;
   };
 
@@ -123,7 +123,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
-    fetcherversion = 4;
+    fetcherVersion = 4;
     hash = lib.fakeHash;
   };
 
