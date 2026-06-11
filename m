From: "Tim Schumacher" <timschumi@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] silver-searcher-ng: enable recommended packaging attributes
Date: Thu, 11 Jun 2026 23:18:21 +0000
Message-ID: <530882.patch.8e079e0225f2@nixpkgs.nixlore.dev>
In-Reply-To: <530882@nixpkgs.nixlore.dev>
References: <530882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530882/commits/8e079e0225f26cedfeaf53f6cd52e67f9b87ab4f
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/silver-searcher-ng/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/si/silver-searcher-ng/package.nix b/pkgs/by-name/si/silver-searcher-ng/package.nix
index ba71da4ed9a8..e0f76f7aad0a 100644
--- a/pkgs/by-name/si/silver-searcher-ng/package.nix
+++ b/pkgs/by-name/si/silver-searcher-ng/package.nix
@@ -52,6 +52,9 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postCheck
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://github.com/silver-searcher/silver-searcher-ng";
     description = "Code-searching tool similar to ack, but faster";
