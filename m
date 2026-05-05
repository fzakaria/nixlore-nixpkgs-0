From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/93] aurulent-sans: remove superflous usage of pname
Date: Tue, 05 May 2026 18:04:06 +0000
Message-ID: <516961.patch.ada7faed1999@nixpkgs.nixlore.dev>
In-Reply-To: <516961@nixpkgs.nixlore.dev>
References: <516961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516961/commits/ada7faed1999b0d140a515eaf64a66a62b093e40
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/aurulent-sans/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/au/aurulent-sans/package.nix b/pkgs/by-name/au/aurulent-sans/package.nix
index 162664f9f879..cc432f5272a2 100644
--- a/pkgs/by-name/au/aurulent-sans/package.nix
+++ b/pkgs/by-name/au/aurulent-sans/package.nix
@@ -11,7 +11,7 @@ stdenvNoCC.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "deepfire";
     repo = "hartke-aurulent-sans";
-    rev = "${pname}-${version}";
+    rev = "aurulent-sans-${version}";
     hash = "sha256-M/duhgqxXZJq5su9FrsGjZdm+wtO5B5meoDomde+GwY=";
   };
 
