From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] murex: 7.3.1231 -> 7.3.1232
Date: Tue, 03 Nov 2026 13:40:34 +0000
Message-ID: <582687.patch.2fa5fa2c32a3@nixpkgs.nixlore.dev>
In-Reply-To: <582687@nixpkgs.nixlore.dev>
References: <582687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582687/commits/2fa5fa2c32a32b202813f769db9ece110d9c6b5e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/murex/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/murex/package.nix b/pkgs/by-name/mu/murex/package.nix
index 6abca7530527..e61865e39629 100644
--- a/pkgs/by-name/mu/murex/package.nix
+++ b/pkgs/by-name/mu/murex/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "murex";
-  version = "7.3.1231";
+  version = "7.3.1232";
 
   src = fetchFromGitHub {
     owner = "lmorg";
     repo = "murex";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-HBJIPLqjtYmdkh2vONSlzfl4DfGrPkwDGsUwFvpPrRk=";
+    sha256 = "sha256-eehiXcUJNc/5FTjsIiJSW/r1hSHdqUFBAf4kEOQgKig=";
   };
 
   vendorHash = "sha256-NFujuX0lIse0DgcHl670CoPdpekKdjhJxwE8Jlb/atk=";
