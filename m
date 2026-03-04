From: "Lisanna Dettwyler" <lisanna.dettwyler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] kawkab-mono-font: use https for sources
Date: Wed, 04 Mar 2026 13:15:36 +0000
Message-ID: <496560.patch.f0448a7df004@nixpkgs.nixlore.dev>
In-Reply-To: <496560@nixpkgs.nixlore.dev>
References: <496560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496560/commits/f0448a7df004e66700824f47f06482d54a1403f0
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Lisanna Dettwyler <lisanna.dettwyler@gmail.com>
---
 pkgs/by-name/ka/kawkab-mono-font/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ka/kawkab-mono-font/package.nix b/pkgs/by-name/ka/kawkab-mono-font/package.nix
index 9915f0ae52b4..c3a0571c1324 100644
--- a/pkgs/by-name/ka/kawkab-mono-font/package.nix
+++ b/pkgs/by-name/ka/kawkab-mono-font/package.nix
@@ -9,7 +9,7 @@ stdenvNoCC.mkDerivation {
   version = "20151015";
 
   src = fetchzip {
-    url = "http://makkuk.com/kawkab-mono/downloads/kawkab-mono-0.1.zip";
+    url = "https://makkuk.com/kawkab-mono/downloads/kawkab-mono-0.1.zip";
     stripRoot = false;
     hash = "sha256-arZTzXj7Ba5G4WF3eZVGNaONhOsYVPih9iBgsN/lg14=";
   };
