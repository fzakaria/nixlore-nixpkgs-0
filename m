From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] authelia: 4.39.12 -> 4.39.16
Date: Wed, 15 Oct 2025 22:22:34 +0000
Message-ID: <452392.patch.397a01704027@nixpkgs.nixlore.dev>
In-Reply-To: <452392@nixpkgs.nixlore.dev>
References: <452392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452392/commits/397a01704027ec54619230836a24b5693f60561c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/authelia/sources.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/au/authelia/sources.nix b/pkgs/by-name/au/authelia/sources.nix
index 18b0c37e5e37..8665610bf78c 100644
--- a/pkgs/by-name/au/authelia/sources.nix
+++ b/pkgs/by-name/au/authelia/sources.nix
@@ -1,14 +1,14 @@
 { fetchFromGitHub }:
 rec {
   pname = "authelia";
-  version = "4.39.12";
+  version = "4.39.16";
 
   src = fetchFromGitHub {
     owner = "authelia";
     repo = "authelia";
     rev = "v${version}";
-    hash = "sha256-u7TIhOGXfvWdAXvpL5qa43jaoa7PNAVL2MtGEuWBDPc=";
+    hash = "sha256-6rsjwPHxxixcK5S1l3sLb6zW5Qdywc4RFktR0aZEHPk=";
   };
-  vendorHash = "sha256-7RoPv4OvOhiv+TmYOJuW95h/uh2LuTrpUSAZiTvbh7g=";
-  pnpmDepsHash = "sha256-Ck2nqFwDv3OxN0ONA3A+h4Rli1te+EYqKivcqrAInKw=";
+  vendorHash = "sha256-2hEKLSvzCTXs/0s4PQ+0YXWxLAOXPHCnfs3aNGrbnFs=";
+  pnpmDepsHash = "sha256-TELjP4Ny03bvFQ//DBYw3Vn85rRIreywUvUXi0gae1c=";
 }
