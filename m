From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] boost: strictDeps
Date: Wed, 13 May 2026 12:49:11 +0000
Message-ID: <519782.patch.01e4dac6b3c1@nixpkgs.nixlore.dev>
In-Reply-To: <519782@nixpkgs.nixlore.dev>
References: <519782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519782/commits/01e4dac6b3c1ca14ebebe2b59b06f48c692a9be6
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/boost/generic.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
index 09e6aa28c567..5f219a93418a 100644
--- a/pkgs/development/libraries/boost/generic.nix
+++ b/pkgs/development/libraries/boost/generic.nix
@@ -423,5 +423,7 @@ stdenv.mkDerivation {
   ];
   setOutputFlags = false;
 
+  strictDeps = true;
+
   __structuredAttrs = true;
 }
