From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] alcove: add `__structuredAtttrs` and `strictDeps` attributes
Date: Tue, 11 Aug 2026 15:03:53 +0000
Message-ID: <551522.patch.ddbd417cda29@nixpkgs.nixlore.dev>
In-Reply-To: <551522@nixpkgs.nixlore.dev>
References: <551522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551522/commits/ddbd417cda290a4bd7c4206d480fa430976b4bff
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alcove/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/al/alcove/package.nix b/pkgs/by-name/al/alcove/package.nix
index 309d49c52324..7d513d618cef 100644
--- a/pkgs/by-name/al/alcove/package.nix
+++ b/pkgs/by-name/al/alcove/package.nix
@@ -10,6 +10,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "alcove";
   version = "1.7.2";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchurl {
     url = "https://github.com/henrikruscon/alcove-releases/releases/download/${finalAttrs.version}/Alcove.zip";
     hash = "sha256-gzV/BdLt0cl490cPHPK5Q6S4HRaHI/e4zcOdnM+MVYg=";
