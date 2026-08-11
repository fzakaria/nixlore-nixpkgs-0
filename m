From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] dnsi: add meta.changelog
Date: Tue, 11 Aug 2026 22:24:45 +0000
Message-ID: <551649.patch.99da38e65e3c@nixpkgs.nixlore.dev>
In-Reply-To: <551649@nixpkgs.nixlore.dev>
References: <551649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551649/commits/99da38e65e3cada1e0dcac79538bba8b9bbe850b
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dnsi/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/dn/dnsi/package.nix b/pkgs/by-name/dn/dnsi/package.nix
index 1779c0c4f051..7b96aedec543 100644
--- a/pkgs/by-name/dn/dnsi/package.nix
+++ b/pkgs/by-name/dn/dnsi/package.nix
@@ -31,6 +31,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Command line tool to investigate the Domain Name System";
     mainProgram = "dnsi";
     homepage = "https://nlnetlabs.nl/projects/domain/dnsi/";
+    changelog = "https://github.com/NLnetLabs/dnsi/blob/v${finalAttrs.version}/Changelog.md";
     license = lib.licenses.bsd3;
     maintainers = [ lib.maintainers.skyesoss ];
   };
