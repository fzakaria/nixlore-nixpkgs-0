From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boogie: 3.5.6 -> 3.5.7
Date: Tue, 28 Jul 2026 05:25:41 +0000
Message-ID: <546553.patch.f32878b4767e@nixpkgs.nixlore.dev>
In-Reply-To: <546553@nixpkgs.nixlore.dev>
References: <546553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546553/commits/f32878b4767eb232319b0ea18dc23d3d947f5760
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/boogie/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bo/boogie/package.nix b/pkgs/by-name/bo/boogie/package.nix
index e30dfeb9bbbd..ce0da5b7131f 100644
--- a/pkgs/by-name/bo/boogie/package.nix
+++ b/pkgs/by-name/bo/boogie/package.nix
@@ -9,13 +9,13 @@
 
 buildDotnetModule rec {
   pname = "Boogie";
-  version = "3.5.6";
+  version = "3.5.7";
 
   src = fetchFromGitHub {
     owner = "boogie-org";
     repo = "boogie";
     tag = "v${version}";
-    hash = "sha256-rJJXUeUbvJLrqVPY5uHnhoZN4aMJFGkwJ+zOsID7wYs=";
+    hash = "sha256-0jlL5bxaqpuy/er0rmf9Bxik5jZZL4IX13n+sLjTEiA=";
   };
 
   dotnet-sdk = dotnetCorePackages.sdk_8_0;
