From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cddlib: split outputs
Date: Mon, 11 May 2026 00:00:44 +0000
Message-ID: <518890.patch.433c68e84280@nixpkgs.nixlore.dev>
In-Reply-To: <518890@nixpkgs.nixlore.dev>
References: <518890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518890/commits/433c68e8428004cccf2995666120a06b5cea8c6a
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cd/cddlib/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/cd/cddlib/package.nix b/pkgs/by-name/cd/cddlib/package.nix
index 98d81a7db6c2..7d4f6f5d8492 100644
--- a/pkgs/by-name/cd/cddlib/package.nix
+++ b/pkgs/by-name/cd/cddlib/package.nix
@@ -10,6 +10,11 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "cddlib";
   version = "0.94n";
+  outputs = [
+    "out"
+    "doc"
+    "dev"
+  ];
   src = fetchFromGitHub {
     owner = "cddlib";
     repo = "cddlib";
