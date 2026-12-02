From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sq: 0.55.0 -> 0.56.0
Date: Wed, 02 Dec 2026 12:48:55 +0000
Message-ID: <596591.patch.0376e947b4e3@nixpkgs.nixlore.dev>
In-Reply-To: <596591@nixpkgs.nixlore.dev>
References: <596591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596591/commits/0376e947b4e3e8027f1ad79bcd3625953568efdf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/sq/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sq/sq/package.nix b/pkgs/by-name/sq/sq/package.nix
index ff14b7174815..4924bbd66ba2 100644
--- a/pkgs/by-name/sq/sq/package.nix
+++ b/pkgs/by-name/sq/sq/package.nix
@@ -12,16 +12,16 @@ buildGoModule (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "sq";
-  version = "0.55.0";
+  version = "0.56.0";
 
   src = fetchFromGitHub {
     owner = "neilotoole";
     repo = "sq";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RTRjLsaF34BE91KaU8JcMoFZSxeU+lU7z6BAEQCmxnk=";
+    hash = "sha256-/iRw6fQw0EVM+XPlZQGTT744UT1N9SGk5swDnySMW0c=";
   };
 
-  vendorHash = "sha256-X/0fDqw37n8gPtkjB/Z13tDwJvk2qVCIj8bxgJVUhWE=";
+  vendorHash = "sha256-LUS8EJvoP/q8ckuOfc+7XNzxqesatG0EnrUXri71jyI=";
 
   proxyVendor = true;
 
