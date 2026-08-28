From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cairomm_1_16: enable structuredAttrs and strictDeps
Date: Fri, 28 Aug 2026 19:15:50 +0000
Message-ID: <557479.patch.fb9cd261b273@nixpkgs.nixlore.dev>
In-Reply-To: <557479@nixpkgs.nixlore.dev>
References: <557479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557479/commits/fb9cd261b273a269a9aa5ed377e25047c74ee407
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cairomm_1_16/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ca/cairomm_1_16/package.nix b/pkgs/by-name/ca/cairomm_1_16/package.nix
index c4ad5a60d154..4bb542e104dd 100644
--- a/pkgs/by-name/ca/cairomm_1_16/package.nix
+++ b/pkgs/by-name/ca/cairomm_1_16/package.nix
@@ -15,6 +15,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "cairomm";
   version = "1.18.0";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   outputs = [
     "out"
     "dev"
