From: "thomasjm" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] julia.withPackages: bump the augmented registry to 2026-10-07
Date: Wed, 07 Oct 2026 19:07:49 +0000
Message-ID: <571467.patch.f8b9bedcae74@nixpkgs.nixlore.dev>
In-Reply-To: <571467@nixpkgs.nixlore.dev>
References: <571467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571467/commits/f8b9bedcae74d498254775e8d87f90e5cc21818a
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/julia-modules/registry.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/julia-modules/registry.nix b/pkgs/development/julia-modules/registry.nix
index a58adf812385..a34f905d409d 100644
--- a/pkgs/development/julia-modules/registry.nix
+++ b/pkgs/development/julia-modules/registry.nix
@@ -3,7 +3,7 @@
 fetchFromGitHub {
   owner = "CodeDownIO";
   repo = "General";
-  rev = "4b19a1dc55d2877e85a5d0e98702b75872210e9d";
-  sha256 = "sha256-mVeBTpEQnW3fvJu1+4T8z+earMjEgtdy0tnZnAxz/pk=";
-  # date = "2025-08-12T05:20:40+00:00";
+  rev = "e088849bbd45ef9e129605703aea210390e90805";
+  sha256 = "sha256-3jwEy4x0iGS1kukayEEHPDNMaC/inw8AKZ8+HD/6RAg=";
+  # date = "2026-10-07T18:54:35+00:00";
 }
