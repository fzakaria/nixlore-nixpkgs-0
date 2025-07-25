From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] q: refactor src section
Date: Fri, 25 Jul 2025 15:00:28 +0000
Message-ID: <428368.patch.6c104734a800@nixpkgs.nixlore.dev>
In-Reply-To: <428368@nixpkgs.nixlore.dev>
References: <428368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428368/commits/6c104734a800657f8b89a14937d73992fff9cc92
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/q/q/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/q/q/package.nix b/pkgs/by-name/q/q/package.nix
index 89b76fcf2618..644a8ab321f9 100644
--- a/pkgs/by-name/q/q/package.nix
+++ b/pkgs/by-name/q/q/package.nix
@@ -11,8 +11,8 @@ buildGoModule rec {
   src = fetchFromGitHub {
     owner = "natesales";
     repo = "q";
-    rev = "v${version}";
-    sha256 = "sha256-Chvh+L1RV/T/blFjGS2wiJynXxbWE6eKbu4TRTFTb3o=";
+    tag = "v${version}";
+    hash = "sha256-Chvh+L1RV/T/blFjGS2wiJynXxbWE6eKbu4TRTFTb3o=";
   };
 
   vendorHash = "sha256-7OknLdkJB3ujX/DL+DVdWFK5RcoEw5R9h/KY4OfKeCw=";
