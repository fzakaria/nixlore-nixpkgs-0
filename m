From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pulseaudio-dlna: unstable-2021-11-09 -> 0.6.4.1
Date: Wed, 27 Aug 2025 17:42:59 +0000
Message-ID: <437600.patch.9f0e2eee40aa@nixpkgs.nixlore.dev>
In-Reply-To: <437600@nixpkgs.nixlore.dev>
References: <437600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437600/commits/9f0e2eee40aa7dc7d70f29c5db73ff34af1b3830
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pulseaudio-dlna/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pu/pulseaudio-dlna/package.nix b/pkgs/by-name/pu/pulseaudio-dlna/package.nix
index f8fc1118d21b..313963f4771c 100644
--- a/pkgs/by-name/pu/pulseaudio-dlna/package.nix
+++ b/pkgs/by-name/pu/pulseaudio-dlna/package.nix
@@ -19,7 +19,7 @@
 
 python3Packages.buildPythonApplication {
   pname = "pulseaudio-dlna";
-  version = "unstable-2021-11-09";
+  version = "0.6.4.1";
   format = "setuptools";
 
   src = fetchFromGitHub {
