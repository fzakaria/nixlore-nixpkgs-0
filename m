From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libversion: 3.0.4 -> 3.0.5
Date: Mon, 02 Nov 2026 01:54:26 +0000
Message-ID: <582044.patch.0988e6233aff@nixpkgs.nixlore.dev>
In-Reply-To: <582044@nixpkgs.nixlore.dev>
References: <582044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582044/commits/0988e6233aff3d53d7a7929b16b0d01ea680e386
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libversion/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libversion/package.nix b/pkgs/by-name/li/libversion/package.nix
index e9fe43fd2337..8ffba540c635 100644
--- a/pkgs/by-name/li/libversion/package.nix
+++ b/pkgs/by-name/li/libversion/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libversion";
-  version = "3.0.4";
+  version = "3.0.5";
 
   src = fetchFromGitHub {
     owner = "repology";
     repo = "libversion";
     rev = finalAttrs.version;
-    hash = "sha256-USgSwAdRHEepq9ZTDHVWkPsZjljfh9sEWOZRfu0H7Go=";
+    hash = "sha256-7NyfK4mAXbIyfKzYHFkm3lmz+I0yqKmRkwm5OZXUCtw=";
   };
 
   nativeBuildInputs = [ cmake ];
