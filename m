From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] pangomm_2_48: enable structuredAttrs and strictDeps
Date: Sat, 05 Sep 2026 07:14:17 +0000
Message-ID: <560130.patch.4365298b0fba@nixpkgs.nixlore.dev>
In-Reply-To: <560130@nixpkgs.nixlore.dev>
References: <560130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560130/commits/4365298b0fbad3ad5e5d147b4830e21723b80914
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pangomm_2_48/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pa/pangomm_2_48/package.nix b/pkgs/by-name/pa/pangomm_2_48/package.nix
index 04c7c2d0cece..e57099e368f7 100644
--- a/pkgs/by-name/pa/pangomm_2_48/package.nix
+++ b/pkgs/by-name/pa/pangomm_2_48/package.nix
@@ -16,6 +16,9 @@ stdenv.mkDerivation rec {
   pname = "pangomm";
   version = "2.56.2";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   outputs = [
     "out"
     "dev"
