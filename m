From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stylelint: 17.16.0 -> 18.1.0
Date: Sat, 28 Nov 2026 00:15:09 +0000
Message-ID: <594399.patch.551ed21201b0@nixpkgs.nixlore.dev>
In-Reply-To: <594399@nixpkgs.nixlore.dev>
References: <594399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594399/commits/551ed21201b0ae2f23e9acf927c59c134d355b59
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stylelint/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stylelint/package.nix b/pkgs/by-name/st/stylelint/package.nix
index 5550fdcbe5d0..13afe6dfd0cc 100644
--- a/pkgs/by-name/st/stylelint/package.nix
+++ b/pkgs/by-name/st/stylelint/package.nix
@@ -6,16 +6,16 @@
 }:
 buildNpmPackage rec {
   pname = "stylelint";
-  version = "17.16.0";
+  version = "18.1.0";
 
   src = fetchFromGitHub {
     owner = "stylelint";
     repo = "stylelint";
     tag = version;
-    hash = "sha256-PKOmPhDQpY63//gVLjt81Zvb9aNKW63l7dyTYfq5xQc=";
+    hash = "sha256-G12boERiERnMJsrXnfcemt77r4Az6GjWYO5YNwlPfOA=";
   };
 
-  npmDepsHash = "sha256-6QXOKwMxXy5+ncl0R3ATFmo59974Wc+ZU4mvr1DIO1g=";
+  npmDepsHash = "sha256-X13MOcV+qWj/YTVL8DfGmnJHgRXYcXTY7u3om/sI5N8=";
 
   npmFlags = [ "--legacy-peer-deps" ];
 
