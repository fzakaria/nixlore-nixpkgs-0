From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] zeekscript: 1.3.2-unstable-2025-09-29 -> 1.3.2-unstable-2025-11-10
Date: Wed, 05 Nov 2025 22:23:21 +0000
Message-ID: <458965.patch.02d6428b08e3@nixpkgs.nixlore.dev>
In-Reply-To: <458965@nixpkgs.nixlore.dev>
References: <458965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458965/commits/02d6428b08e3f2453f2ee75ffe40f76fff365498
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/zeek/zeekscript/blob/7f3d41b495cc87ee0db5cc90ccd0f5c9a23487df/CHANGES
---
 pkgs/by-name/ze/zeekscript/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zeekscript/package.nix b/pkgs/by-name/ze/zeekscript/package.nix
index 3bb3567c1da8..26bc495ece64 100644
--- a/pkgs/by-name/ze/zeekscript/package.nix
+++ b/pkgs/by-name/ze/zeekscript/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "zeekscript";
-  version = "1.3.2-unstable-2025-09-29";
+  version = "1.3.2-unstable-2025-11-10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zeek";
     repo = "zeekscript";
-    rev = "f0fa5746633a709759a94695fcc81b43feb8e2d9";
-    hash = "sha256-g4Iv9xw6Owuqi+UudRzWatK09mjNDWdp0cBvH7iuV+U=";
+    rev = "7f3d41b495cc87ee0db5cc90ccd0f5c9a23487df";
+    hash = "sha256-IpoDSLPDF2p/Yuijb3xtvs1zivtYrKny/pY5dRL56QA=";
   };
 
   build-system = with python3.pkgs; [ setuptools ];
