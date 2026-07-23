From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] ddccontrol: categorize inputs
Date: Thu, 23 Jul 2026 15:01:54 +0000
Message-ID: <544891.patch.74a8d352e681@nixpkgs.nixlore.dev>
In-Reply-To: <544891@nixpkgs.nixlore.dev>
References: <544891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544891/commits/74a8d352e681df38937c4dc7a63f697f8a022aa3
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dd/ddccontrol/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/dd/ddccontrol/package.nix b/pkgs/by-name/dd/ddccontrol/package.nix
index a1cbaca5bbff..8cc71aa06291 100644
--- a/pkgs/by-name/dd/ddccontrol/package.nix
+++ b/pkgs/by-name/dd/ddccontrol/package.nix
@@ -2,11 +2,15 @@
   lib,
   stdenv,
   fetchFromGitHub,
+
+  # nativeBuildInputs
   autoreconfHook,
   intltool,
+  pkg-config,
+
+  # buildInputs
   libxml2,
   pciutils,
-  pkg-config,
   gtk2,
   ddccontrol-db,
 }:
