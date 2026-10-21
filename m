From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] riscv-pk: 1.0.0-unstable-2024-10-09 -> 1.0.0-unstable-2025-09-18
Date: Wed, 21 Oct 2026 02:20:21 +0000
Message-ID: <576649.patch.911dabc20bcb@nixpkgs.nixlore.dev>
In-Reply-To: <576649@nixpkgs.nixlore.dev>
References: <576649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576649/commits/911dabc20bcb59bf1bd3954af3fc43e97ed40cf5
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/riscv-pk/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ri/riscv-pk/package.nix b/pkgs/by-name/ri/riscv-pk/package.nix
index 595c16a7f379..a28ca04a9a2a 100644
--- a/pkgs/by-name/ri/riscv-pk/package.nix
+++ b/pkgs/by-name/ri/riscv-pk/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation {
   pname = "riscv-pk";
-  version = "1.0.0-unstable-2024-10-09";
+  version = "1.0.0-unstable-2025-09-18";
 
   src = fetchFromGitHub {
     owner = "riscv-software-src";
     repo = "riscv-pk";
-    rev = "abadfdc507d5a75b6272dc360e70a80a510c758a";
-    sha256 = "sha256-02qcj0TAs7g4CSorWWbUzouS6mNthUOSdeocibw5g2A=";
+    rev = "9c61d29846d8521d9487a57739330f9682d5b542";
+    sha256 = "sha256-jYva0aIom809y02WgEYEdeqMMjh5DcvoFVzF3nyHqkw=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
