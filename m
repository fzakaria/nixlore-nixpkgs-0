From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] matrix-commander: fix build
Date: Sat, 24 Oct 2026 14:31:15 +0000
Message-ID: <578336.patch.11fb3a21b7c2@nixpkgs.nixlore.dev>
In-Reply-To: <578336@nixpkgs.nixlore.dev>
References: <578336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578336/commits/11fb3a21b7c25de86c5d8a0643359f77ba2f0145
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/matrix-commander/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ma/matrix-commander/package.nix b/pkgs/by-name/ma/matrix-commander/package.nix
index 97ed63a26da1..635e7a36f1e5 100644
--- a/pkgs/by-name/ma/matrix-commander/package.nix
+++ b/pkgs/by-name/ma/matrix-commander/package.nix
@@ -25,6 +25,7 @@ python3Packages.buildPythonApplication rec {
       -e '/argparse/d' \
       -e '/asyncio/d' \
       -e '/datetime/d' \
+      -e '/async-timeout/d' \
       setup.cfg requirements.txt
   '';
 
