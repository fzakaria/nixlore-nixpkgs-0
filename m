From: "Madeline Hashcube" <madeline@hashcube.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] delta-icon-theme: fix ratchets NPV-164 and NPV-166
Date: Sat, 07 Nov 2026 07:43:14 +0000
Message-ID: <584323.patch.7e6008fe286b@nixpkgs.nixlore.dev>
In-Reply-To: <584323@nixpkgs.nixlore.dev>
References: <584323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584323/commits/7e6008fe286b38dd5228ead5360a436d36df9b36
X-GitHub-Login: hashcube-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/delta-icon-theme/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/de/delta-icon-theme/package.nix b/pkgs/by-name/de/delta-icon-theme/package.nix
index 839c85afc60e..d71dfbb2c9d0 100644
--- a/pkgs/by-name/de/delta-icon-theme/package.nix
+++ b/pkgs/by-name/de/delta-icon-theme/package.nix
@@ -12,6 +12,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "delta-icon-theme";
   version = "2026.08.09+27029645";
 
+  strictDeps = true;
+
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "Delta-Icons";
     repo = "linux";
