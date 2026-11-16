From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paretosecurity: 0.3.24 -> 0.3.26
Date: Mon, 16 Nov 2026 09:12:20 +0000
Message-ID: <588936.patch.f175f7d1e8e3@nixpkgs.nixlore.dev>
In-Reply-To: <588936@nixpkgs.nixlore.dev>
References: <588936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588936/commits/f175f7d1e8e3e7e4a3fa07dd9d2a8263941dfce4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paretosecurity/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/paretosecurity/package.nix b/pkgs/by-name/pa/paretosecurity/package.nix
index d724a6eb2d47..28e16b07c668 100644
--- a/pkgs/by-name/pa/paretosecurity/package.nix
+++ b/pkgs/by-name/pa/paretosecurity/package.nix
@@ -17,13 +17,13 @@ buildGoModule (finalAttrs: {
     webkitgtk_4_1
   ];
   pname = "paretosecurity";
-  version = "0.3.24";
+  version = "0.3.26";
 
   src = fetchFromGitHub {
     owner = "ParetoSecurity";
     repo = "agent";
     rev = finalAttrs.version;
-    hash = "sha256-9ZdBtIeUcmMQg4D6vwyMMjvPYxZ4ehQdHeCRJJgzwWk=";
+    hash = "sha256-6oTGto6/GarCdl+BmUR1iLlpgRXsQS3gEEe7WXJcVBE=";
   };
 
   vendorHash = "sha256-tQkiAVrV1Tjv1VlBJWtfP9vBiiK845EBqM7QvJVsVB8=";
