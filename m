From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] asnmap: enable darwin support
Date: Mon, 26 Oct 2026 13:59:52 +0000
Message-ID: <579233.patch.1abe20b9fa8f@nixpkgs.nixlore.dev>
In-Reply-To: <579233@nixpkgs.nixlore.dev>
References: <579233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579233/commits/1abe20b9fa8fd059812f929bc2c9e99f866a8a81
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asnmap/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/as/asnmap/package.nix b/pkgs/by-name/as/asnmap/package.nix
index 814666e4a008..05e06e87d3e6 100644
--- a/pkgs/by-name/as/asnmap/package.nix
+++ b/pkgs/by-name/as/asnmap/package.nix
@@ -11,6 +11,7 @@ buildGoModule (finalAttrs: {
   pname = "asnmap";
   version = "1.2.0";
 
+  __darwinAllowLocalNetworking = true;
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
