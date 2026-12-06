From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] meilisearch: use structuredAttrs
Date: Sun, 06 Dec 2026 01:06:06 +0000
Message-ID: <598155.patch.e9e2198bb23d@nixpkgs.nixlore.dev>
In-Reply-To: <598155@nixpkgs.nixlore.dev>
References: <598155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598155/commits/e9e2198bb23d2c4e164dc2e1e70a10a15e7634da
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meilisearch/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/me/meilisearch/package.nix b/pkgs/by-name/me/meilisearch/package.nix
index 969bed8937ed..3c77df428580 100644
--- a/pkgs/by-name/me/meilisearch/package.nix
+++ b/pkgs/by-name/me/meilisearch/package.nix
@@ -13,6 +13,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "meilisearch";
   version = "1.59.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "meilisearch";
     repo = "meilisearch";
