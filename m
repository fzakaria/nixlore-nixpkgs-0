From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] prisma_7: update fetchPnpmDeps.fetcherVersion to 3
Date: Thu, 19 Feb 2026 14:31:54 +0000
Message-ID: <492116.patch.056e224b28c4@nixpkgs.nixlore.dev>
In-Reply-To: <492116@nixpkgs.nixlore.dev>
References: <492116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492116/commits/056e224b28c46c9b1f52b8357823d2ec668d31e0
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4c1d99b9b7fa9cc2f14cafa9e8608c7e1657156f)
---
 pkgs/by-name/pr/prisma_7/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/prisma_7/package.nix b/pkgs/by-name/pr/prisma_7/package.nix
index f767d11986ca..113c33111ead 100644
--- a/pkgs/by-name/pr/prisma_7/package.nix
+++ b/pkgs/by-name/pr/prisma_7/package.nix
@@ -36,8 +36,8 @@ stdenv.mkDerivation (finalAttrs: {
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_10;
-    fetcherVersion = 1;
-    hash = "sha256-2I3QeSWCoZDNVrWY0VySHT05T4FQ0PQLoMirs2vuuNM=";
+    fetcherVersion = 3;
+    hash = "sha256-HZsrHYUh4nxUgwVbmJ+fV4/OZvEWDKkD4CT8hIt1SRY=";
   };
 
   patchPhase = ''
