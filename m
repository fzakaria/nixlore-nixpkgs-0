From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asn1scc: 4.9.54.0 -> 4.9.69.0
Date: Tue, 03 Nov 2026 09:46:59 +0000
Message-ID: <582612.patch.0f7121496449@nixpkgs.nixlore.dev>
In-Reply-To: <582612@nixpkgs.nixlore.dev>
References: <582612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582612/commits/0f712149644985fd9090a40a9212e2eefcf8b15c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asn1scc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/as/asn1scc/package.nix b/pkgs/by-name/as/asn1scc/package.nix
index 3460486cc846..01ac81dfce24 100644
--- a/pkgs/by-name/as/asn1scc/package.nix
+++ b/pkgs/by-name/as/asn1scc/package.nix
@@ -10,13 +10,13 @@
 }:
 buildDotnetModule (finalAttrs: {
   pname = "asn1scc";
-  version = "4.9.54.0";
+  version = "4.9.69.0";
 
   src = fetchFromGitHub {
     owner = "esa";
     repo = "asn1scc";
     tag = finalAttrs.version;
-    hash = "sha256-KIzFwQmBjACyNlM3bHzGnGwb6Oz60O05tPvtn3zQqMc=";
+    hash = "sha256-TqbxM/BsfNEpep1pIJXOLhYRenXeKsmNX5aRI2AN09o=";
   };
 
   nativeBuildInputs = with pkgs; [ jre ];
