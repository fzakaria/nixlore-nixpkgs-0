From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cairomm_1_0: enable structuredAttrs and strictDeps
Date: Fri, 28 Aug 2026 19:15:49 +0000
Message-ID: <557479.patch.1e3431622c55@nixpkgs.nixlore.dev>
In-Reply-To: <557479@nixpkgs.nixlore.dev>
References: <557479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557479/commits/1e3431622c555415f1c250cf5d10fc85b9efa0a7
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cairomm_1_0/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ca/cairomm_1_0/package.nix b/pkgs/by-name/ca/cairomm_1_0/package.nix
index 06fc8e71d9d2..7d48339c2704 100644
--- a/pkgs/by-name/ca/cairomm_1_0/package.nix
+++ b/pkgs/by-name/ca/cairomm_1_0/package.nix
@@ -15,6 +15,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "cairomm";
   version = "1.14.5";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   outputs = [
     "out"
     "dev"
