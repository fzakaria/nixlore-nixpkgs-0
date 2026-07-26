From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iotools: fix version
Date: Sun, 26 Jul 2026 00:09:21 +0000
Message-ID: <545800.patch.f401b5d066f6@nixpkgs.nixlore.dev>
In-Reply-To: <545800@nixpkgs.nixlore.dev>
References: <545800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545800/commits/f401b5d066f6484eb005c7b62b87336e448eaeee
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Link: https://github.com/NixOS/nixpkgs/issues/541820

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/io/iotools/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/io/iotools/package.nix b/pkgs/by-name/io/iotools/package.nix
index 1e3a33d548b0..b85a48fbd56f 100644
--- a/pkgs/by-name/io/iotools/package.nix
+++ b/pkgs/by-name/io/iotools/package.nix
@@ -6,7 +6,9 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "iotools";
-  version = "unstable-2017-12-11";
+  version = "1.6-unstable-2017-12-11";
+
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "adurbin";
