From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bloodhound: mark as insecure
Date: Wed, 09 Sep 2026 03:04:40 +0000
Message-ID: <561489.patch.46485bd11107@nixpkgs.nixlore.dev>
In-Reply-To: <561489@nixpkgs.nixlore.dev>
References: <561489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561489/commits/46485bd11107288bd242d34ec46f44e20ec9d4d8
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bloodhound/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/bl/bloodhound/package.nix b/pkgs/by-name/bl/bloodhound/package.nix
index a51da69f4297..10f8ecc2cad2 100644
--- a/pkgs/by-name/bl/bloodhound/package.nix
+++ b/pkgs/by-name/bl/bloodhound/package.nix
@@ -138,5 +138,8 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ akechishiro ];
     platforms = [ "x86_64-linux" ];
     mainProgram = "BloodHound";
+    knownVulnerabilities = [
+      "upstream is deprecated, using Electron 11 which was EOL in 2021"
+    ];
   };
 })
