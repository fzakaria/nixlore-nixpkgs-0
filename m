From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] materia-kde-theme: 20220714 -> 20220823
Date: Wed, 11 Feb 2026 05:22:43 +0000
Message-ID: <489324.patch.29e2e464e646@nixpkgs.nixlore.dev>
In-Reply-To: <489324@nixpkgs.nixlore.dev>
References: <489324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489324/commits/29e2e464e646a1497cc4a606ac4ab560bc716ec8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/materia-kde-theme/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/materia-kde-theme/package.nix b/pkgs/by-name/ma/materia-kde-theme/package.nix
index 34c6574b2966..aaf373ce8275 100644
--- a/pkgs/by-name/ma/materia-kde-theme/package.nix
+++ b/pkgs/by-name/ma/materia-kde-theme/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "materia-kde-theme";
-  version = "20220714";
+  version = "20220823";
 
   src = fetchFromGitHub {
     owner = "PapirusDevelopmentTeam";
     repo = "materia-kde";
     rev = finalAttrs.version;
-    sha256 = "sha256-/LA+H2ekxuO1RpfaPJruRGeWPVopA0rZUxU4Mh7YQ0s=";
+    sha256 = "sha256-/O+/L6C9WjxhfWZ8RzIeimNU+8sjKvbDvQwNlvVOjU4=";
   };
 
   makeFlags = [ "PREFIX=$(out)" ];
