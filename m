From: "Winter M" <winter@antithesis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jujutsu: remove superfluous `versionCheckProgram`
Date: Mon, 23 Nov 2026 22:43:26 +0000
Message-ID: <592309.patch.95250645d83d@nixpkgs.nixlore.dev>
In-Reply-To: <592309@nixpkgs.nixlore.dev>
References: <592309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592309/commits/95250645d83dda35dad2406b9d5abd8c5d60aaa2
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/jujutsu/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ju/jujutsu/package.nix b/pkgs/by-name/ju/jujutsu/package.nix
index 3bdb5424dbfc..9104207466f3 100644
--- a/pkgs/by-name/ju/jujutsu/package.nix
+++ b/pkgs/by-name/ju/jujutsu/package.nix
@@ -102,7 +102,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
-  versionCheckProgram = "${placeholder "out"}/bin/jj";
 
   passthru = {
     updateScript = nix-update-script { };
