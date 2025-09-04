From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trinity: 1.9-unstable-2024-09-19 -> 1.9-unstable-2025-09-02
Date: Thu, 04 Sep 2025 21:52:01 +0000
Message-ID: <440257.patch.169c944d48bb@nixpkgs.nixlore.dev>
In-Reply-To: <440257@nixpkgs.nixlore.dev>
References: <440257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440257/commits/169c944d48bbce59af62d13d6894167d80c9ed25
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trinity/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/trinity/package.nix b/pkgs/by-name/tr/trinity/package.nix
index b99895bcbe51..c9ebebd5ba34 100644
--- a/pkgs/by-name/tr/trinity/package.nix
+++ b/pkgs/by-name/tr/trinity/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "trinity";
-  version = "1.9-unstable-2024-09-19";
+  version = "1.9-unstable-2025-09-02";
 
   src = fetchFromGitHub {
     owner = "kernelslacker";
     repo = "trinity";
-    rev = "ba2360ed84a8c521d9c34af9c909315ea7c62aad";
-    hash = "sha256-lj27EtMzj+ULrAJh27rjiuL3/SzW/NRMG65l8sBi8k4=";
+    rev = "294c46522620afffd7b57af7ef743131ff55a488";
+    hash = "sha256-Fm9bwJ/ofDgSbe/YUgl22Rf0F+NCV32xLPA2kw36zFs=";
   };
 
   postPatch = ''
