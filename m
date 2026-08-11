From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] dnst: add meta.changelog
Date: Tue, 11 Aug 2026 22:24:44 +0000
Message-ID: <551649.patch.c6f859c5a6d8@nixpkgs.nixlore.dev>
In-Reply-To: <551649@nixpkgs.nixlore.dev>
References: <551649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551649/commits/c6f859c5a6d8037dc79a5adbc87e2f1d7ac85a54
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dnst/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/dn/dnst/package.nix b/pkgs/by-name/dn/dnst/package.nix
index ae7164e53545..099b7647a114 100644
--- a/pkgs/by-name/dn/dnst/package.nix
+++ b/pkgs/by-name/dn/dnst/package.nix
@@ -47,6 +47,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Toolset to assist DNS operators with zone and nameserver maintenance";
     mainProgram = "dnst";
     homepage = "https://nlnetlabs.nl/projects/domain/dnst/";
+    changelog = "https://github.com/NLnetLabs/dnst/blob/v${finalAttrs.version}/Changelog.md";
     license = lib.licenses.bsd3;
     maintainers = [ lib.maintainers.skyesoss ];
   };
