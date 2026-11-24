From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gh-gei: 1.35.0 -> 1.36.0
Date: Tue, 24 Nov 2026 00:24:31 +0000
Message-ID: <592348.patch.723fde5601d7@nixpkgs.nixlore.dev>
In-Reply-To: <592348@nixpkgs.nixlore.dev>
References: <592348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592348/commits/723fde5601d73a00d1ac277b86d69627d725f3ff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/gh-gei/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gh/gh-gei/package.nix b/pkgs/by-name/gh/gh-gei/package.nix
index 14cfb34787be..e6edc1fcf3bd 100644
--- a/pkgs/by-name/gh/gh-gei/package.nix
+++ b/pkgs/by-name/gh/gh-gei/package.nix
@@ -7,13 +7,13 @@
 
 buildDotnetModule rec {
   pname = "gh-gei";
-  version = "1.35.0";
+  version = "1.36.0";
 
   src = fetchFromGitHub {
     owner = "github";
     repo = "gh-gei";
     rev = "v${version}";
-    hash = "sha256-5h35XavOEWgnwyirABfjDpHlI2GkzGxNR2u3/UfgpCg=";
+    hash = "sha256-MjXp5xbzgFmeVhOCJvJWa/8XFxPoeV6hVUe1WEYnPdg=";
   };
 
   dotnet-sdk = dotnetCorePackages.sdk_8_0_4xx;
