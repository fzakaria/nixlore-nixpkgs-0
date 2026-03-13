From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bqn: 2024-05-13 -> 2026-03-01
Date: Fri, 13 Mar 2026 11:52:33 +0000
Message-ID: <499531.patch.843c85a4c897@nixpkgs.nixlore.dev>
In-Reply-To: <499531@nixpkgs.nixlore.dev>
References: <499531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499531/commits/843c85a4c897c7575c3d049881f34e19c7a2be2c
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bq/bqn/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bq/bqn/package.nix b/pkgs/by-name/bq/bqn/package.nix
index 28dac55e2b6c..6e8bb264e364 100644
--- a/pkgs/by-name/bq/bqn/package.nix
+++ b/pkgs/by-name/bq/bqn/package.nix
@@ -8,13 +8,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "bqn";
-  version = "0-unstable-2024-05-13";
+  version = "0-unstable-2026-03-01";
 
   src = fetchFromGitHub {
     owner = "mlochbaum";
     repo = "BQN";
-    rev = "c971a177421d532a13c4b7515535552df19681e1";
-    hash = "sha256-Fru1IIb4IxBQxrEEBoRYStxBqYJJqd+Q+Hwyk++QA68=";
+    rev = "df1d848328194249e68635f8b8c04641d9fa6bdc";
+    hash = "sha256-2S675ru67bcSSXGLEWfPkyW+U+cHzKs/HbM8ZSWMcEs=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
