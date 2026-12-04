From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openshadinglanguage: 1.15.8.0 -> 1.15.9.0
Date: Fri, 04 Dec 2026 20:34:28 +0000
Message-ID: <597641.patch.b2e0bfc2f1ae@nixpkgs.nixlore.dev>
In-Reply-To: <597641@nixpkgs.nixlore.dev>
References: <597641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597641/commits/b2e0bfc2f1aebb942c18d6a38358eb00e940dea8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openshadinglanguage/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openshadinglanguage/package.nix b/pkgs/by-name/op/openshadinglanguage/package.nix
index 713d05a6eccc..a8946e0d6784 100644
--- a/pkgs/by-name/op/openshadinglanguage/package.nix
+++ b/pkgs/by-name/op/openshadinglanguage/package.nix
@@ -22,13 +22,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "openshadinglanguage";
-  version = "1.15.8.0";
+  version = "1.15.9.0";
 
   src = fetchFromGitHub {
     owner = "AcademySoftwareFoundation";
     repo = "OpenShadingLanguage";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+SJjrqcbtAlYbZQ4f0FnJ1rNlzRzmtWjJPzKxvx4g2c=";
+    hash = "sha256-L8VG/45p6qs9QqLA6U+jod0KI/OvjrN76+fwBJpT+vA=";
   };
 
   patches = [ ./libclang-no-shared.patch ];
