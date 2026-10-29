From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] matrix-commander: fix build
Date: Thu, 29 Oct 2026 01:02:11 +0000
Message-ID: <580329.patch.5f4775fb40bf@nixpkgs.nixlore.dev>
In-Reply-To: <580329@nixpkgs.nixlore.dev>
References: <580329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580329/commits/5f4775fb40bf3d69bdb10e4aaa08e7e895583f28
X-GitHub-Login: OscarLezcano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 11fb3a21b7c25de86c5d8a0643359f77ba2f0145)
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
 
