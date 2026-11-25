From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nhost-cli: 1.52.0 -> 1.53.0
Date: Wed, 25 Nov 2026 07:25:24 +0000
Message-ID: <592871.patch.f4564902de5f@nixpkgs.nixlore.dev>
In-Reply-To: <592871@nixpkgs.nixlore.dev>
References: <592871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592871/commits/f4564902de5fc4e0e51ea9dc9272e09d6458ac6e
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nh/nhost-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nh/nhost-cli/package.nix b/pkgs/by-name/nh/nhost-cli/package.nix
index 8dd2ccfd9055..4f3b76965519 100644
--- a/pkgs/by-name/nh/nhost-cli/package.nix
+++ b/pkgs/by-name/nh/nhost-cli/package.nix
@@ -7,13 +7,13 @@
 
 buildGo127Module (finalAttrs: {
   pname = "nhost-cli";
-  version = "1.52.0";
+  version = "1.53.0";
 
   src = fetchFromGitHub {
     owner = "nhost";
     repo = "nhost";
     tag = "cli@${finalAttrs.version}";
-    hash = "sha256-QcUvPtByLlMbxoR6HqxsEmyETXnlyiAg7ukyya4IdAA=";
+    hash = "sha256-S0TtbtnpmAYo6GmJFP1Ox6e926W0/D3a5XYk6NJvLmY=";
   };
 
   subPackages = [ "cli" ];
