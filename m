From: "Joel Granados" <joel.granados.oss@joelgranados.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vmctl: 0.99-unstable-2024-05-14 -> 1.00
Date: Thu, 14 Aug 2025 11:30:38 +0000
Message-ID: <433636.patch.8660791fef5f@nixpkgs.nixlore.dev>
In-Reply-To: <433636@nixpkgs.nixlore.dev>
References: <433636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433636/commits/8660791fef5f0eac44062c3e199c91ac737efdd9
X-GitHub-Login: Joelgranados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Joel Granados <joel.granados.oss@joelgranados.com>
---
 pkgs/by-name/vm/vmctl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vm/vmctl/package.nix b/pkgs/by-name/vm/vmctl/package.nix
index fd6f7a145da6..1cb5d96ce31a 100644
--- a/pkgs/by-name/vm/vmctl/package.nix
+++ b/pkgs/by-name/vm/vmctl/package.nix
@@ -16,13 +16,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "vmctl";
-  version = "0.99-unstable-2024-05-14";
+  version = "1.00";
 
   src = fetchFromGitHub {
     owner = "SamsungDS";
     repo = "vmctl";
-    rev = "5b6b7084b8cba06b474c0e020df965237f2c832c";
-    hash = "sha256-yDgaY2RJXBjWkMSQb4JaJzMGLFzowfOGixSRzzv2iIk=";
+    rev = "8cc71d4350f4f5814ffd7a3091a5c1a9d2e25158";
+    hash = "sha256-nIJEgd62yq3DKhaMnB2OEaGN/zC5/Z5cTtO3iQEVF44=";
   };
 
   dontBuild = true;
