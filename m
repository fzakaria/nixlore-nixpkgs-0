From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lstk: 1.0.1 -> 1.4.0
Date: Mon, 12 Oct 2026 13:45:32 +0000
Message-ID: <573203.patch.b4975a2511a1@nixpkgs.nixlore.dev>
In-Reply-To: <573203@nixpkgs.nixlore.dev>
References: <573203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573203/commits/b4975a2511a19c26f7ed6d178e81d0c19260bebf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ls/lstk/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ls/lstk/package.nix b/pkgs/by-name/ls/lstk/package.nix
index 20a633c87209..332bd85a9762 100644
--- a/pkgs/by-name/ls/lstk/package.nix
+++ b/pkgs/by-name/ls/lstk/package.nix
@@ -7,7 +7,7 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "lstk";
-  version = "1.0.1";
+  version = "1.4.0";
 
   __structuredAttrs = true;
 
@@ -15,10 +15,10 @@ buildGoModule (finalAttrs: {
     owner = "localstack";
     repo = "lstk";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-QXc/VVejMgf3UdSmy6Xl6zZud+559/l4RFYc16zlNBw=";
+    sha256 = "sha256-kSGK45O0ktPuJgDvQTIo4H7R9zw63y2JTyQqtzcdpvs=";
   };
 
-  vendorHash = "sha256-AQ2hQ1PYqd0gFBr0Bhxe7F6RxoC9QVsoNmBWxWbMSuw=";
+  vendorHash = "sha256-Jdgip/Ltr/stDFlcaCZ7hoBrVZCc/NkN6EgXUSW7Pwk=";
 
   excludedPackages = "test/integration";
 
