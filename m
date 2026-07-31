From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neonmodem: 1.0.7 -> 1.1.0
Date: Fri, 31 Jul 2026 20:09:44 +0000
Message-ID: <547886.patch.eed93d3f69e5@nixpkgs.nixlore.dev>
In-Reply-To: <547886@nixpkgs.nixlore.dev>
References: <547886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547886/commits/eed93d3f69e5b42adc16e5688c0f267e85e3db43
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neonmodem/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/neonmodem/package.nix b/pkgs/by-name/ne/neonmodem/package.nix
index 53b817f498df..1b6332986fb8 100644
--- a/pkgs/by-name/ne/neonmodem/package.nix
+++ b/pkgs/by-name/ne/neonmodem/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "neonmodem";
-  version = "1.0.7";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "mrusme";
     repo = "neonmodem";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gwhQG8H1OnGQmawPQ3m6VKVooBh8rZaNr6FDl6fgZXc=";
+    hash = "sha256-O12zkygenzSMNwV5gqJuW5/vCblU/ebbT/0JotrfNiQ=";
   };
 
-  vendorHash = "sha256-zqQtuyFrsDB1xRdl4cbaTsCawMrBvcu78zXgU2jUwHI=";
+  vendorHash = "sha256-PAtt72mGPDyS1wZMHOwrO8crC0mJ1GPAIm3i5T16xQY=";
 
   passthru.updateScript = nix-update-script { };
 
@@ -44,7 +44,10 @@ buildGoModule (finalAttrs: {
     homepage = "https://neonmodem.com";
     downloadPage = "https://github.com/mrusme/neonmodem/releases";
     changelog = "https://github.com/mrusme/neonmodem/releases/tag/v${finalAttrs.version}";
+
+    # license is expected to change with the next release (commit: b3b5ff2)
     license = lib.licenses.gpl3Only;
+
     maintainers = with lib.maintainers; [ acuteaangle ];
     mainProgram = "neonmodem";
   };
