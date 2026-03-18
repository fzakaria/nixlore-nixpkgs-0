From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chibi: 0.11 -> 0.12
Date: Wed, 18 Mar 2026 06:54:00 +0000
Message-ID: <500940.patch.2e2ca3ae11ed@nixpkgs.nixlore.dev>
In-Reply-To: <500940@nixpkgs.nixlore.dev>
References: <500940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500940/commits/2e2ca3ae11ed4c0d4c18e55cb109457156f15bdd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chibi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/chibi/package.nix b/pkgs/by-name/ch/chibi/package.nix
index 49018564bc39..02442eb15f34 100644
--- a/pkgs/by-name/ch/chibi/package.nix
+++ b/pkgs/by-name/ch/chibi/package.nix
@@ -6,14 +6,14 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "0.11";
+  version = "0.12";
   pname = "chibi-scheme";
 
   src = fetchFromGitHub {
     owner = "ashinn";
     repo = "chibi-scheme";
     rev = finalAttrs.version;
-    sha256 = "sha256-i+xiaYwM7a+0T824VSuh7UUNI6HV9KpqzQPE1WAZ+As=";
+    sha256 = "sha256-TQT3/fZqgQP5UfCKN1ShvGgxdjfNdUWnpqdHKQMJHzY=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
